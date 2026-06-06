/// Generador de respaldo: V/F y flashcards estructuradas desde oraciones legibles.
library;

import '../../core/constants.dart';
import '../../data/models/pregunta_generada.dart';
import '../file_parser/text_cleaner.dart';
import 'nursing_patterns.dart';
import 'structured_flashcard_builder.dart';

class SimpleContentGenerator {
  List<PreguntaGenerada> generate(String text) {
    if (TextCleaner.readabilityScore(text) < 0.6) return [];

    final results = <PreguntaGenerada>[];
    final seen = <String>{};

    final sentences = TextCleaner.extractSentencesRelaxed(text);
    for (final s in sentences) {
      if (results.where((r) => r.tipo == TipoPregunta.verdaderoFalso).length >= 12) break;
      _addTrueFalse(results, seen, s);
    }

    for (var i = 0; i < sentences.length - 1; i++) {
      if (results.where((r) => r.esFlashcard).length >= 15) break;
      final a = sentences[i];
      final b = sentences[i + 1];
      if (a.length >= 25 && a.length <= 85 && b.length >= 40 && b.length <= 400) {
        final card = StructuredFlashcardBuilder.build(title: a, body: b, emoji: '📝');
        if (card != null) _addCard(results, seen, card);
      }
    }

    return results;
  }

  void _addTrueFalse(
    List<PreguntaGenerada> results,
    Set<String> seen,
    String oracion,
  ) {
    final key = 'vf:${oracion.toLowerCase()}';
    if (seen.contains(key)) return;
    seen.add(key);

    results.add(
      PreguntaGenerada(
        tipo: TipoPregunta.verdaderoFalso,
        pregunta: oracion,
        respuestaCorrecta: 'verdadero',
        explicacion: 'Según el material de estudio.',
        conceptoClave: NursingPatterns.detectarConcepto(oracion),
      ),
    );
  }

  void _addCard(List<PreguntaGenerada> results, Set<String> seen, PreguntaGenerada card) {
    final key = '${card.frenteFlashcard?.toLowerCase()}';
    if (key == null || seen.contains(key)) return;
    seen.add(key);
    results.add(card);
  }
}
