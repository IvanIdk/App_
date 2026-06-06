/// Parsea **preguntas de quiz** desde HTML (opción múltiple, V/F, completar).
///
/// Busca bloques `div.pregunta` con `data-tipo="opcion_multiple"` etc.
/// Las respuestas correctas van en `data-correcta="true"` o `data-correcta="verdadero"`.
library;

import 'package:html/dom.dart';
import 'package:html/parser.dart' as html_parser;

import '../../core/collection_utils.dart';
import '../../core/constants.dart';
import 'html_parse_utils.dart';
import '../../data/models/pregunta_generada.dart';

class HtmlQuizParser {
  HtmlQuizParser._();

  static const maxLen = 800;

  static List<PreguntaGenerada> parse(String input) {
    final raw = input.trim();
    if (raw.isEmpty) return [];

    if (raw.contains('<') && raw.contains('>')) {
      final doc = html_parser.parse(raw);
      stripUnsafeHtmlNodes(doc);
      return _dedupeQuiz(_parseDocument(doc));
    }

    return _dedupeQuiz(_parsePlainText(raw));
  }

  static List<PreguntaGenerada> _parseDocument(Document doc) {
    final out = <PreguntaGenerada>[];

    final blocks = <Element>[
      ...doc.querySelectorAll('.pregunta, .quiz-pregunta, .quiz-question, .question-item'),
      ...doc.querySelectorAll('[data-tipo]'),
    ];

    final seen = <Element>{};
    for (final block in blocks) {
      if (!seen.add(block)) continue;
      final q = _parseBlock(block);
      if (q != null) out.add(q);
    }

    // Bloques .quiz contenedores
    for (final quiz in doc.querySelectorAll('.quiz, .simulacro, .cuestionario')) {
      for (final child in quiz.children) {
        final q = _parseBlock(child);
        if (q != null) out.add(q);
      }
    }

    return out;
  }

  static PreguntaGenerada? _parseBlock(Element block) {
    final tipoRaw = block.attributes['data-tipo'] ??
        block.attributes['data-type'] ??
        _tipoFromClass(block.classes);
    final tipo = _normalizeTipo(tipoRaw);

    final enunciado = _extractEnunciado(block);
    if (enunciado == null || enunciado.length < 10) return null;

    switch (tipo) {
      case TipoPregunta.verdaderoFalso:
        return _parseVF(block, enunciado);
      case TipoPregunta.completar:
        return _parseCompletar(block, enunciado);
      case TipoPregunta.opcionMultiple:
      default:
        return _parseOpcionMultiple(block, enunciado);
    }
  }

  static PreguntaGenerada? _parseVF(Element block, String enunciado) {
    var correcta = (block.attributes['data-correcta'] ??
            block.attributes['data-answer'] ??
            _text(block.querySelector('.respuesta, .answer, .correcta')) ??
            '')
        .toLowerCase()
        .trim();

    if (correcta.isEmpty) {
      final li = block.querySelector('[data-correcta], .correcta, .correct');
      final liText = li != null ? _text(li) : null;
      if (liText != null) correcta = liText.toLowerCase();
    }

    if (correcta.contains('falso') || correcta == 'f' || correcta == 'false') {
      correcta = 'falso';
    } else if (correcta.contains('verdadero') || correcta == 'v' || correcta == 'true') {
      correcta = 'verdadero';
    } else {
      return null;
    }

    return PreguntaGenerada(
      tipo: TipoPregunta.verdaderoFalso,
      pregunta: enunciado,
      respuestaCorrecta: correcta,
      explicacion: _text(block.querySelector('.explicacion, .feedback')),
    );
  }

  static PreguntaGenerada? _parseCompletar(Element block, String enunciado) {
    final resp = block.attributes['data-respuesta'] ??
        block.attributes['data-correcta'] ??
        block.attributes['data-answer'] ??
        _text(block.querySelector('.respuesta, .answer, .correcta'));
    if (resp == null || resp.trim().length < 2) return null;

    return PreguntaGenerada(
      tipo: TipoPregunta.completar,
      pregunta: enunciado,
      respuestaCorrecta: resp.trim(),
      explicacion: _text(block.querySelector('.explicacion, .feedback')),
    );
  }

  static PreguntaGenerada? _parseOpcionMultiple(Element block, String enunciado) {
    final opciones = <String>[];
    String? correcta;

    final optionEls = block.querySelectorAll(
      '.opciones li, .opciones .opcion, ul.opciones li, ol.opciones li, '
      '.option, .opcion, [data-opcion]',
    );

    for (final el in optionEls) {
      final text = _cleanOption(_text(el));
      if (text == null || text.length < 2) continue;

      final isCorrect = el.attributes.containsKey('data-correcta') ||
          el.attributes['data-correct'] == 'true' ||
          el.classes.contains('correcta') ||
          el.classes.contains('correct') ||
          el.classes.contains('is-correct');

      opciones.add(text);
      if (isCorrect) correcta = text;
    }

    if (opciones.length < 2) {
      // Párrafos A) B) C) dentro del bloque
      final body = block.text;
      final parsed = _parseOptionsFromText(body);
      opciones.addAll(parsed.$1);
      correcta ??= parsed.$2;
    }

    final dataCorrecta = block.attributes['data-correcta'] ?? block.attributes['data-answer'];
    if (correcta == null && dataCorrecta != null) {
      correcta = _resolveCorrecta(dataCorrecta, opciones);
    }

    if (opciones.length < 2 || correcta == null) return null;
    if (!opciones.contains(correcta)) {
      opciones.add(correcta);
    }

    return PreguntaGenerada(
      tipo: TipoPregunta.opcionMultiple,
      pregunta: enunciado,
      respuestaCorrecta: correcta,
      opciones: opciones.toSet().toList(),
      explicacion: _text(block.querySelector('.explicacion, .feedback')),
    );
  }

  static (List<String>, String?) _parseOptionsFromText(String text) {
    final opciones = <String>[];
    String? correcta;
    final lines = text.split('\n');

    for (final line in lines) {
      final m = RegExp(r'^[A-Da-d][\)\.\:]\s*(.+)$').firstMatch(line.trim());
      if (m != null) {
        opciones.add(m.group(1)!.trim());
      }
      final c = RegExp(r'correcta?\s*:\s*([A-Da-d])', caseSensitive: false).firstMatch(line);
      if (c != null && opciones.isNotEmpty) {
        final idx = c.group(1)!.toUpperCase().codeUnitAt(0) - 65;
        if (idx >= 0 && idx < opciones.length) correcta = opciones[idx];
      }
    }
    return (opciones, correcta);
  }

  static String? _resolveCorrecta(String hint, List<String> opciones) {
    final h = hint.trim().toLowerCase();
    if (opciones.contains(hint.trim())) return hint.trim();

    if (h.length == 1 && h.codeUnitAt(0) >= 97 && h.codeUnitAt(0) <= 122) {
      final idx = h.codeUnitAt(0) - 97;
      if (idx < opciones.length) return opciones[idx];
    }
    if (h.length == 1 && h.codeUnitAt(0) >= 65 && h.codeUnitAt(0) <= 90) {
      final idx = h.codeUnitAt(0) - 65;
      if (idx < opciones.length) return opciones[idx];
    }

    for (final o in opciones) {
      if (o.toLowerCase() == h) return o;
    }
    return null;
  }

  static String? _extractEnunciado(Element block) {
    final el = block.querySelector(
      '.enunciado, .pregunta-texto, .question-text, .stem, h3, h4, p',
    );
    if (el != null) {
      final t = _text(el);
      if (t != null && t.length >= 10) return t;
    }
    return _text(block);
  }

  static String? _tipoFromClass(Set<String> classes) {
    final blob = classes.join(' ').toLowerCase();
    if (blob.contains('verdadero') || blob.contains('v-f') || blob.contains('vf')) {
      return TipoPregunta.verdaderoFalso;
    }
    if (blob.contains('completar') || blob.contains('cloze')) {
      return TipoPregunta.completar;
    }
    if (blob.contains('opcion') || blob.contains('multiple') || blob.contains('choice')) {
      return TipoPregunta.opcionMultiple;
    }
    return null;
  }

  static String _normalizeTipo(String? raw) {
    if (raw == null) return TipoPregunta.opcionMultiple;
    final t = raw.toLowerCase().replaceAll('-', '_');
    if (t.contains('verdadero') || t == 'vf' || t == 'true_false' || t == 'bool') {
      return TipoPregunta.verdaderoFalso;
    }
    if (t.contains('completar') || t == 'cloze' || t == 'fill') {
      return TipoPregunta.completar;
    }
    return TipoPregunta.opcionMultiple;
  }

  static List<PreguntaGenerada> _parsePlainText(String raw) {
    final out = <PreguntaGenerada>[];
    final blocks = raw.split(RegExp(r'\n\s*---+\s*\n'));

    for (final block in blocks) {
      final lines = block.split('\n').map((l) => l.trim()).where((l) => l.isNotEmpty).toList();
      if (lines.isEmpty) continue;

      var tipo = TipoPregunta.opcionMultiple;
      if (lines.first.toUpperCase().contains('[VF]')) {
        tipo = TipoPregunta.verdaderoFalso;
        lines.removeAt(0);
      } else if (lines.first.toUpperCase().contains('[OM]')) {
        lines.removeAt(0);
      } else if (lines.first.toUpperCase().contains('[COMPLETAR]')) {
        tipo = TipoPregunta.completar;
        lines.removeAt(0);
      }

      if (lines.isEmpty) continue;

      if (tipo == TipoPregunta.verdaderoFalso) {
        final enunciado = lines.first;
        final respLine = lines.length > 1 ? lines[1] : '';
        final correcta = respLine.toLowerCase().contains('falso') ? 'falso' : 'verdadero';
        out.add(PreguntaGenerada(
          tipo: tipo,
          pregunta: enunciado,
          respuestaCorrecta: correcta,
        ));
        continue;
      }

      if (tipo == TipoPregunta.completar) {
        final resp = lines.length > 1 ? lines.last : '';
        if (resp.toLowerCase().startsWith('respuesta')) {
          final ans = resp.split(':').skip(1).join(':').trim();
          out.add(PreguntaGenerada(
            tipo: tipo,
            pregunta: lines.first,
            respuestaCorrecta: ans,
          ));
        }
        continue;
      }

      final parsed = _parseOptionsFromText(block);
      if (parsed.$1.length >= 2 && parsed.$2 != null) {
        final enunciado = lines.firstWhere(
          (l) => !RegExp(r'^[A-Da-d][\)\.\:]').hasMatch(l) && !l.toLowerCase().contains('correcta'),
          orElse: () => lines.first,
        );
        out.add(PreguntaGenerada(
          tipo: TipoPregunta.opcionMultiple,
          pregunta: enunciado,
          respuestaCorrecta: parsed.$2!,
          opciones: parsed.$1,
        ));
      }
    }

    return out;
  }

  static String? _text(Element? el) {
    if (el == null) return null;
    var t = el.text.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (t.length > maxLen) t = '${t.substring(0, maxLen - 1)}…';
    return t.isEmpty ? null : t;
  }

  static String? _cleanOption(String? s) {
    if (s == null) return null;
    var t = s.replaceAll(RegExp(r'^[A-Da-d][\)\.\:]\s*'), '').trim();
    return t.isEmpty ? null : t;
  }

  static List<PreguntaGenerada> _dedupeQuiz(List<PreguntaGenerada> items) {
    return dedupeByKey(items, (q) => '${q.tipo}:${q.pregunta.toLowerCase()}');
  }
}
