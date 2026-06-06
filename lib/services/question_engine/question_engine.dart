/// Motor de preguntas **sin IA en la nube**.
///
/// Recibe texto plano (PDF, OCR, pegado manual) y ejecuta varios generadores:
/// - INMP / directivas (contenido obstétrico)
/// - Flashcards universales
/// - Verdadero/falso, opción múltiple, completar
///
/// Cada generador devuelve [PreguntaGenerada]; al final se fusionan y deduplican.
/// Ver [MaterialRepository.uploadAndGenerate].
library;

import '../../core/collection_utils.dart';
import '../../data/models/pregunta_generada.dart';
import '../file_parser/text_cleaner.dart';
import 'cloze_generator.dart';
import 'directive_content_generator.dart';
import 'inmp_obstetric_generator.dart';
import 'universal_study_generator.dart';
import 'multiple_choice_generator.dart';
import 'simple_content_generator.dart';
import 'true_false_generator.dart';

class QuestionEngine {
  QuestionEngine({
    UniversalStudyGenerator? universalGenerator,
    TrueFalseGenerator? trueFalseGenerator,
    ClozeGenerator? clozeGenerator,
    MultipleChoiceGenerator? multipleChoiceGenerator,
    DirectiveContentGenerator? directiveGenerator,
    InmpObstetricGenerator? inmpGenerator,
    SimpleContentGenerator? simpleGenerator,
  })  : _universal = universalGenerator ?? UniversalStudyGenerator(),
        _trueFalse = trueFalseGenerator ?? TrueFalseGenerator(),
        _cloze = clozeGenerator ?? ClozeGenerator(),
        _multipleChoice = multipleChoiceGenerator ?? MultipleChoiceGenerator(),
        _directive = directiveGenerator ?? DirectiveContentGenerator(),
        _inmp = inmpGenerator ?? InmpObstetricGenerator(),
        _simple = simpleGenerator ?? SimpleContentGenerator();

  final UniversalStudyGenerator _universal;
  final TrueFalseGenerator _trueFalse;
  final ClozeGenerator _cloze;
  final MultipleChoiceGenerator _multipleChoice;
  final DirectiveContentGenerator _directive;
  final InmpObstetricGenerator _inmp;
  final SimpleContentGenerator _simple;

  /// Ejecuta todos los generadores sobre el texto extraído.
  List<PreguntaGenerada> generateAll(String text) {
    final cleaned = TextCleaner.clean(text);
    if (cleaned.trim().length < 50) return [];

    var merged = <PreguntaGenerada>[
      ..._inmp.generate(cleaned),
      ..._directive.generate(cleaned),
      ..._universal.generate(cleaned),
      ..._trueFalse.generate(cleaned),
      ..._cloze.generate(cleaned),
      ..._multipleChoice.generate(cleaned),
    ];

    if (merged.where((p) => !p.esFlashcard).length < 3) {
      merged = [...merged, ..._simple.generate(cleaned)];
    }

    return dedupeByKey(
      merged,
      (item) => '${item.tipo}:${item.pregunta.toLowerCase()}',
    );
  }
}
