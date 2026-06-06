/// Representa una pregunta **antes** de guardarse en SQLite.
///
/// La generan [QuestionEngine] o los importadores HTML.
/// Tras la revisión del usuario, [MaterialRepository.guardarPreguntasGeneradas]
/// las inserta en `Preguntas` o `Flashcards`.
///
/// - `esFlashcard == true` → no entra al quiz (solo modo flashcards)
/// - `opciones` → JSON en BD para opción múltiple
library;

class PreguntaGenerada {
  const PreguntaGenerada({
    required this.tipo,
    required this.pregunta,
    required this.respuestaCorrecta,
    this.opciones = const [],
    this.explicacion,
    this.conceptoClave = 'general',
    this.frenteFlashcard,
    this.reversoFlashcard,
  });

  final String tipo;
  final String pregunta;
  final String respuestaCorrecta;
  final List<String> opciones;
  final String? explicacion;
  final String conceptoClave;
  final String? frenteFlashcard;
  final String? reversoFlashcard;

  bool get esFlashcard => tipo == 'flashcard';
}
