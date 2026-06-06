/// Una respuesta dada durante un quiz (memoria en la sesión, no tabla aparte).
///
/// Se usa en [QuizResultScreen] para mostrar la retroalimentación final.
library;

import '../../../data/database/app_database.dart';

class QuizAnswerRecord {
  const QuizAnswerRecord({
    required this.pregunta,
    required this.respuestaDada,
    required this.acerto,
  });

  final Pregunta pregunta;
  final String respuestaDada;
  final bool acerto;
}
