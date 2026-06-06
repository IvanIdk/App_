/// Estadísticas agregadas para el panel de progreso.
library;

class DashboardStats {
  const DashboardStats({
    required this.totalIntentos,
    required this.intentosCorrectos,
    required this.totalPreguntas,
    required this.totalFlashcards,
    required this.totalMateriales,
    required this.repasosPendientes,
    required this.rachaDias,
    required this.minutosHoy,
    required this.metaDiaria,
    required this.actividadSemanal,
    required this.precisionSemanal,
  });

  final int totalIntentos;
  final int intentosCorrectos;
  final int totalPreguntas;
  final int totalFlashcards;
  final int totalMateriales;
  final int repasosPendientes;
  final int rachaDias;
  final int minutosHoy;
  final int metaDiaria;

  /// Intentos por día (últimos 7, índice 0 = hace 6 días).
  final List<int> actividadSemanal;

  /// % aciertos por día (0–100), misma longitud que [actividadSemanal].
  final List<int> precisionSemanal;

  int get precisionGlobal =>
      totalIntentos == 0 ? 0 : ((intentosCorrectos / totalIntentos) * 100).round();

  double get progresoMetaHoy =>
      metaDiaria == 0 ? 0 : (minutosHoy / metaDiaria).clamp(0.0, 1.0);
}

class SrsRepasoItem {
  const SrsRepasoItem({
    required this.srsId,
    required this.unidadId,
    required this.isFlashcard,
    required this.itemId,
    required this.titulo,
    required this.respuesta,
    this.conceptoClave,
  });

  final int srsId;
  final int unidadId;
  final bool isFlashcard;
  final int itemId;
  final String titulo;
  final String respuesta;
  final String? conceptoClave;
}
