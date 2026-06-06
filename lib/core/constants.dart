/// Constantes globales de la aplicación.
library;

/// Tipos de pregunta soportados por el motor de generación.
class TipoPregunta {
  TipoPregunta._();

  static const opcionMultiple = 'opcion_multiple';
  static const verdaderoFalso = 'verdadero_falso';
  static const completar = 'completar';
  static const flashcard = 'flashcard';
}

/// Categorías de prioridad de estudio según créditos UC.
class PrioridadCurso {
  PrioridadCurso._();

  static const muyAlta = 'muy_alta';
  static const alta = 'alta';
  static const media = 'media';
  static const baja = 'baja';
}

/// Tipos de logros registrados localmente.
class TipoLogro {
  TipoLogro._();

  static const quizAprobado = 'quiz_aprobado';
  static const quizPerfecto = 'quiz_perfecto';
  static const rachaDias = 'racha_dias';
  static const unidadCompletada = 'unidad_completada';
}
