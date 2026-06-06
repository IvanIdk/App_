/// Flashcards estructuradas para cualquier material de estudio (no solo INMP).
library;

import '../../data/models/pregunta_generada.dart';
import '../file_parser/text_cleaner.dart';
import 'nursing_patterns.dart';
import 'structured_flashcard_builder.dart';

class UniversalStudyGenerator {
  static const _maxCards = 28;

  List<PreguntaGenerada> generate(String text) {
    final results = <PreguntaGenerada>[];
    final seen = <String>{};

    for (final fn in [
      _fromDefiniciones,
      _fromSecciones,
      _fromNumerados,
      _fromListasConEncabezado,
      _fromEsDefinicion,
      _fromPreguntasImplicitas,
      _fromParesOraciones,
    ]) {
      fn(text, results, seen);
      if (results.length >= _maxCards) break;
    }

    return results.take(_maxCards).toList();
  }

  void _fromDefiniciones(String text, List<PreguntaGenerada> results, Set<String> seen) {
    for (final match in NursingPatterns.definicion.allMatches(text)) {
      _push(results, seen, match.group(1)!, match.group(2)!, emoji: '📖');
    }
    for (final match in NursingPatterns.definicionGuion.allMatches(text)) {
      _push(results, seen, match.group(1)!, match.group(2)!, emoji: '📖');
    }
    for (final match in NursingPatterns.definicionEs.allMatches(text)) {
      _push(results, seen, match.group(1)!, match.group(2)!, emoji: '📖');
    }
  }

  void _fromEsDefinicion(String text, List<PreguntaGenerada> results, Set<String> seen) {
    final pattern = RegExp(
      r'\b([A-Za-zÁÉÍÓÚáéíóúñÑ][\wáéíóúñÁÉÍÓÚÑ\s\-]{2,45})\s+es\s+([^\.!\n]{15,220})',
      caseSensitive: false,
    );
    for (final match in pattern.allMatches(text)) {
      _push(results, seen, match.group(1)!, match.group(2)!, emoji: '💡');
    }
  }

  void _fromSecciones(String text, List<PreguntaGenerada> results, Set<String> seen) {
    final lines = text.split('\n');
    String? sectionTitle;
    final bodyLines = <String>[];

    void flush() {
      if (sectionTitle == null || bodyLines.isEmpty) return;
      final body = bodyLines.join(' ').replaceAll(RegExp(r'\s+'), ' ').trim();
      if (body.length >= 30) {
        _push(results, seen, sectionTitle, body, emoji: '📌');
      }
      bodyLines.clear();
    }

    for (final raw in lines) {
      final line = raw.trim();
      if (line.isEmpty) continue;

      final header = RegExp(
        r'^((?:CAP[ÍI]TULO|TEMA|UNIDAD|OBJETIVO|INTRODUCCI[ÓO]N|INDICACIONES|'
        r'CONTRAINDICACIONES|DEFINICI[ÓO]N|ETIOLOG[ÍI]A|FISIOPATOLOG[ÍI]A|TRATAMIENTO|'
        r'DIAGN[ÓO]STICO|MANEJO|COMPLICACIONES|CUIDADOS)[^\n:]{0,50})\s*[:\-]?\s*(.*)$',
        caseSensitive: false,
      ).firstMatch(line);

      if (header != null) {
        flush();
        sectionTitle = header.group(1)!.trim();
        final rest = header.group(2)?.trim() ?? '';
        if (rest.length >= 20) {
          _push(results, seen, sectionTitle, rest, emoji: '📌');
          sectionTitle = null;
        }
      } else if (sectionTitle != null) {
        if (TextCleaner.isReadable(line, minLen: 12, maxLen: 300)) {
          bodyLines.add(line);
        }
        if (bodyLines.length >= 4) flush();
      }
    }
    flush();
  }

  void _fromNumerados(String text, List<PreguntaGenerada> results, Set<String> seen) {
    final pattern = RegExp(
      r'(?:^|\n)\s*(\d{1,2})[\.\)]\s*([^\n]{8,90})\s*[\n:]\s*([^\n]{20,400})',
      multiLine: true,
    );
    for (final match in pattern.allMatches(text)) {
      final title = match.group(2)!.trim();
      final body = match.group(3)!.trim();
      _push(results, seen, title, body, emoji: '🔢');
    }
  }

  void _fromPreguntasImplicitas(String text, List<PreguntaGenerada> results, Set<String> seen) {
    final lines = TextCleaner.extractLinesRelaxed(text);
    for (final line in lines) {
      if (!line.contains('?') && !line.contains('¿')) continue;
      if (line.length < 15 || line.length > 100) continue;
      final key = line.toLowerCase();
      if (seen.contains(key)) continue;

      final idx = text.indexOf(line);
      if (idx < 0) continue;
      final after = text.substring(idx + line.length).trimLeft();
      final answer = after.split(RegExp(r'[\n\.]')).firstWhere(
            (s) => s.trim().length > 20,
            orElse: () => '',
          );
      if (answer.isEmpty) continue;

      _push(results, seen, line, answer.trim(), emoji: '❓');
    }
  }

  void _fromParesOraciones(String text, List<PreguntaGenerada> results, Set<String> seen) {
    final sentences = TextCleaner.extractSentencesRelaxed(text);
    for (var i = 0; i < sentences.length - 1 && results.length < 25; i++) {
      final a = sentences[i];
      final b = sentences[i + 1];

      if (a.length < 20 || a.length > 90) continue;
      if (b.length < 35 || b.length > 350) continue;
      if (a.contains('?')) continue;

      final titleWords = a.split(' ').length;
      if (titleWords < 4 || titleWords > 14) continue;

      _push(results, seen, a, b, emoji: '📝');
    }
  }

  void _fromListasConEncabezado(String text, List<PreguntaGenerada> results, Set<String> seen) {
    final blocks = text.split(RegExp(r'\n\s*\n'));
    for (final block in blocks) {
      final lines = block
          .split('\n')
          .map((l) => l.trim())
          .where((l) => l.isNotEmpty)
          .toList();
      if (lines.length < 2) continue;

      final header = lines.first;
      if (header.length > 70 || header.length < 5) continue;
      if (!TextCleaner.isReadable(header, minLen: 5, maxLen: 70)) continue;

      final bullets = lines.skip(1).where((l) {
        return RegExp(r'^[•\-\*\d]').hasMatch(l) || l.length > 25;
      }).take(5).map((l) => l.replaceFirst(RegExp(r'^[•\-\*\d\.\)]\s*'), '')).toList();

      if (bullets.length < 2) continue;

      final body = bullets.map((b) => '• $b').join('\n');
      _push(results, seen, header, body, emoji: '📋');
    }
  }

  void _push(
    List<PreguntaGenerada> results,
    Set<String> seen,
    String title,
    String body, {
    String? emoji,
  }) {
    final card = StructuredFlashcardBuilder.build(
      title: title,
      body: body,
      emoji: emoji,
    );
    if (card == null) return;

    final rev = card.reversoFlashcard ?? '';
    final key =
        '${card.frenteFlashcard?.toLowerCase()}|${TextCleaner.safePrefix(rev, 40)}';
    if (seen.contains(key)) return;
    seen.add(key);

    results.add(card);
  }
}
