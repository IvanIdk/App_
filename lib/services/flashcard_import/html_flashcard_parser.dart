/// Parsea **solo flashcards** desde HTML.
///
/// Formatos soportados: `div.flashcard` con `.front` / `.back`, tablas 2 columnas,
/// texto plano separado por `---`. No confundir con preguntas quiz (ver [HtmlQuizParser]).
library;

import 'package:html/dom.dart';
import 'package:html/parser.dart' as html_parser;

import '../../core/collection_utils.dart';
import '../../core/flashcard_format.dart';
import 'html_parse_utils.dart';

class ParsedFlashcard {
  const ParsedFlashcard({
    required this.front,
    required this.back,
    this.subtitle,
  });

  final String front;
  final String back;
  final String? subtitle;

  String get frenteEncoded {
    if (subtitle != null && subtitle!.trim().isNotEmpty) {
      return FlashcardFormat.encodeFrente(front, subtitle!.trim());
    }
    return front;
  }
}

class HtmlFlashcardParser {
  HtmlFlashcardParser._();

  static const minFrontLen = 4;
  static const minBackLen = 8;
  static const maxLen = 1200;

  /// Parsea HTML o texto plano (TSV / bloques con ---).
  static List<ParsedFlashcard> parse(String input) {
    final raw = input.trim();
    if (raw.isEmpty) return [];

    if (raw.contains('<') && raw.contains('>')) {
      final fromHtml = _parseHtml(raw);
      if (fromHtml.isNotEmpty) return _dedupeCards(fromHtml);
    }

    return _dedupeCards(_parsePlainText(raw));
  }

  static List<ParsedFlashcard> _parseHtml(String source) {
    final doc = html_parser.parse(source);
    stripUnsafeHtmlNodes(doc);

    final out = <ParsedFlashcard>[];

    void add(String? front, String? back) {
      final f = _clean(front);
      final b = _clean(back);
      if (!_validPair(f, b)) return;
      final frontStr = f!;
      final backStr = b!;
      final parts = frontStr.split('|||');
      if (parts.length >= 2) {
        out.add(ParsedFlashcard(
          front: parts.first.trim(),
          subtitle: parts[1].trim(),
          back: backStr,
        ));
      } else {
        out.add(ParsedFlashcard(front: frontStr, back: backStr));
      }
    }

    // 1) Bloques .flashcard / .card con .front y .back
    for (final block in doc.querySelectorAll(
      '.flashcard, .flash-card, .flash_card, .fcard, [data-flashcard], article.card',
    )) {
      final frontEl = block.querySelector(
        '.front, .card-front, .frente, .question, .pregunta, header',
      );
      final backEl = block.querySelector(
        '.back, .card-back, .reverso, .answer, .respuesta, .content',
      );
      if (frontEl != null && backEl != null) {
        add(_text(frontEl), _text(backEl));
        continue;
      }
      final children = block.children.where((c) => c.localName != null).toList();
      if (children.length >= 2) {
        add(_text(children.first), _text(children[1]));
      }
    }

    // 2) Pares front/back sueltos en el documento
    final fronts = doc.querySelectorAll('.front, .card-front, .frente');
    for (final frontEl in fronts) {
      final backEl = frontEl.parent?.querySelector('.back, .card-back, .reverso');
      if (backEl != null) add(_text(frontEl), _text(backEl));
    }

    // 3) Tablas 2+ columnas
    for (final row in doc.querySelectorAll('table tr')) {
      final cells = row.querySelectorAll('td, th');
      if (cells.length >= 2) {
        add(_text(cells[0]), _text(cells[1]));
      }
    }

    // 4) details/summary
    for (final d in doc.querySelectorAll('details')) {
      final summary = d.querySelector('summary');
      if (summary == null) continue;
      final backBuffer = StringBuffer();
      for (final node in d.nodes) {
        if (node is Element && node.localName != 'summary') {
          backBuffer.write('${_text(node)} ');
        }
      }
      add(_text(summary), backBuffer.toString());
    }

    // 5) Listas de definición
    final dts = doc.querySelectorAll('dt');
    for (final dt in dts) {
      final dd = dt.nextElementSibling;
      if (dd != null && dd.localName == 'dd') add(_text(dt), _text(dd));
    }

    // 6) Encabezados h2/h3/h4 + párrafo siguiente
    for (final h in doc.querySelectorAll('h2, h3, h4')) {
      if (_inQuizContext(h)) continue;
      final next = h.nextElementSibling;
      if (next != null && _isTextBlock(next.localName)) {
        add(_text(h), _text(next));
      }
    }

    // 7) Filas genéricas con data-front / data-back
    for (final el in doc.querySelectorAll('[data-front], [data-question]')) {
      final front = el.attributes['data-front'] ?? el.attributes['data-question'] ?? '';
      final back = el.attributes['data-back'] ??
          el.attributes['data-answer'] ??
          el.parent?.querySelector('[data-back]')?.attributes['data-back'] ??
          '';
      if (back.isNotEmpty) add(front, back);
    }

    // 8) li con separador interno (pregunta: respuesta)
    for (final li in doc.querySelectorAll('li')) {
      if (_inQuizContext(li)) continue;
      final t = _text(li);
      final split = _splitColon(t);
      if (split != null) add(split.$1, split.$2);
    }

    return out;
  }

  static List<ParsedFlashcard> _parsePlainText(String raw) {
    final out = <ParsedFlashcard>[];
    final blocks = raw.split(RegExp(r'\n\s*---+\s*\n|\n\s*###+\s*\n'));

    for (final block in blocks) {
      final lines = block
          .split('\n')
          .map((l) => l.trim())
          .where((l) => l.isNotEmpty)
          .toList();
      if (lines.isEmpty) continue;

      if (lines.length >= 2) {
        final front = lines.first.replaceFirst(RegExp(r'^#+\s*'), '');
        final back = lines.skip(1).join('\n');
        final parts = front.split('|||');
        if (parts.length >= 2) {
          out.add(ParsedFlashcard(
            front: parts.first.trim(),
            subtitle: parts[1].trim(),
            back: _clean(back) ?? '',
          ));
        } else if (_validPair(front, back)) {
          out.add(ParsedFlashcard(front: front, back: back));
        }
        continue;
      }

      final line = lines.first;
      final tab = line.split('\t');
      if (tab.length >= 2) {
        out.add(ParsedFlashcard(front: tab[0].trim(), back: tab.sublist(1).join(' ').trim()));
        continue;
      }

      final split = _splitColon(line);
      if (split != null) {
        out.add(ParsedFlashcard(front: split.$1, back: split.$2));
      }
    }

    return out;
  }

  static (String, String)? _splitColon(String line) {
    final idx = line.indexOf(':');
    if (idx < 8 || idx > line.length - 10) return null;
    final a = line.substring(0, idx).trim();
    final b = line.substring(idx + 1).trim();
    if (!_validPair(a, b)) return null;
    return (a, b);
  }

  static bool _isTextBlock(String? tag) {
    return tag == 'p' || tag == 'div' || tag == 'ul' || tag == 'ol';
  }

  static bool _inQuizContext(Element el) {
    Element? cur = el;
    while (cur != null) {
      final classes = cur.classes.map((c) => c.toLowerCase()).join(' ');
      if (classes.contains('pregunta') ||
          classes.contains('quiz') ||
          classes.contains('opciones') ||
          cur.attributes.containsKey('data-tipo')) {
        return true;
      }
      cur = cur.parent;
    }
    return false;
  }

  static String? _clean(String? s) {
    if (s == null) return null;
    var t = s.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (t.length > maxLen) t = '${t.substring(0, maxLen - 1)}…';
    return t.isEmpty ? null : t;
  }

  static String _text(Element el) {
    return _clean(el.text) ?? '';
  }

  static bool _validPair(String? front, String? back) {
    if (front == null || back == null) return false;
    return front.length >= minFrontLen &&
        back.length >= minBackLen &&
        front != back;
  }

  static List<ParsedFlashcard> _dedupeCards(List<ParsedFlashcard> items) {
    return dedupeByKey(
      items,
      (c) => '${c.front.toLowerCase()}|${c.back.substring(0, c.back.length.clamp(0, 40))}',
    );
  }
}
