/// Plantilla de prompt para pedir HTML compatible a DeepSeek u otra IA.
library;

class DeepseekFlashcardPrompt {
  DeepseekFlashcardPrompt._();

  static String plantilla({String tema = 'tu material de enfermería'}) => '''
Genera material de estudio en HTML para enfermería sobre: $tema

REGLAS GENERALES:
- Solo HTML (sin markdown, sin texto fuera del HTML).
- Sin JavaScript. Respuestas precisas y clínicamente correctas.

=== FLASHCARDS (memoria) ===
<div class="flashcard">
  <div class="front"><strong>Pregunta o título</strong><p>Subtítulo opcional</p></div>
  <div class="back"><p>Respuesta completa</p></div>
</div>
(8 a 15 flashcards)

=== QUIZ — OPCIÓN MÚLTIPLE (para quiz y simulacro) ===
<div class="pregunta" data-tipo="opcion_multiple">
  <p class="enunciado">¿Enunciado de la pregunta?</p>
  <ul class="opciones">
    <li data-correcta="true">Respuesta correcta</li>
    <li>Distractor 1</li>
    <li>Distractor 2</li>
    <li>Distractor 3</li>
  </ul>
</div>
(10 a 20 preguntas)

=== QUIZ — VERDADERO / FALSO ===
<div class="pregunta" data-tipo="verdadero_falso" data-correcta="verdadero">
  <p class="enunciado">Afirmación clara para evaluar.</p>
</div>
(5 a 10 preguntas; data-correcta="verdadero" o "falso")

Opcional completar:
<div class="pregunta" data-tipo="completar" data-respuesta="texto exacto">
  <p class="enunciado">Frase con concepto a completar.</p>
</div>
''';
}
