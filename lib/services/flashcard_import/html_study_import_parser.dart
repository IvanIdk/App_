/// Punto de entrada para importar HTML de DeepSeek / otra IA.
///
/// Combina:
/// - [HtmlQuizParser] → opción múltiple, V/F, completar (quiz y simulacro)
/// - [HtmlFlashcardParser] → tarjetas de memoria
///
/// Usado desde [MaterialRepository.prepareHtmlStudyImport].
library;

import '../../core/collection_utils.dart';
import '../../core/constants.dart';
import '../../data/models/pregunta_generada.dart';
import 'html_flashcard_parser.dart';
import 'html_quiz_parser.dart';

class HtmlImportPreview {
  const HtmlImportPreview({
    required this.flashcards,
    required this.quiz,
    required this.total,
  });

  final int flashcards;
  final int quiz;
  final int total;
}

class HtmlStudyImportParser {
  HtmlStudyImportParser._();

  static HtmlImportPreview preview(String input) {
    final all = parse(input);
    final fc = all.where((e) => e.esFlashcard).length;
    return HtmlImportPreview(
      flashcards: fc,
      quiz: all.length - fc,
      total: all.length,
    );
  }

  static List<PreguntaGenerada> parse(String input) {
    final quizzes = HtmlQuizParser.parse(input);
    final cards = HtmlFlashcardParser.parse(input);

    final all = <PreguntaGenerada>[
      ...quizzes,
      ...cards.map(
        (c) => PreguntaGenerada(
          tipo: TipoPregunta.flashcard,
          pregunta: c.front,
          respuestaCorrecta: c.back,
          frenteFlashcard: c.frenteEncoded,
          reversoFlashcard: c.back,
          conceptoClave: 'general',
        ),
      ),
    ];

    return dedupeByKey(all, (q) => '${q.tipo}:${q.pregunta.toLowerCase()}');
  }
}
