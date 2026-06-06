/// Estadísticas y panel de aprendizaje.
library;

import '../database/app_database.dart';
import '../models/dashboard_stats.dart';

class AnalyticsRepository {
  AnalyticsRepository(this._db);

  final AppDatabase _db;

  Future<DashboardStats> getDashboardStats() async {
    final perfil = await _db.getPerfil();
    final repasos = await _db.getRepasosPendientes();

    return DashboardStats(
      totalIntentos: await _db.countIntentos(),
      intentosCorrectos: await _db.countIntentosCorrectos(),
      totalPreguntas: await _db.countPreguntasActivas(),
      totalFlashcards: await _db.countFlashcards(),
      totalMateriales: await _db.countMateriales(),
      repasosPendientes: repasos.length,
      rachaDias: perfil?.rachaDias ?? 0,
      minutosHoy: perfil?.minutosHoy ?? 0,
      metaDiaria: perfil?.metaDiariaMinutos ?? 30,
      actividadSemanal: await _db.getIntentosPorDia(),
      precisionSemanal: await _db.getPrecisionPorDia(),
    );
  }

  Future<List<SrsRepasoItem>> getSrsRepasoItems() async {
    final srsList = await _db.getRepasosPendientes();
    final items = <SrsRepasoItem>[];

    for (final srs in srsList) {
      if (srs.flashcardId != null) {
        final fc = await _db.getFlashcardById(srs.flashcardId!);
        if (fc == null) continue;
        items.add(SrsRepasoItem(
          srsId: srs.id,
          unidadId: fc.unidadId,
          isFlashcard: true,
          itemId: fc.id,
          titulo: fc.frente.split('|||').first.trim(),
          respuesta: fc.reverso,
          conceptoClave: fc.conceptoClave,
        ));
      } else if (srs.preguntaId != null) {
        final p = await _db.getPreguntaById(srs.preguntaId!);
        if (p == null) continue;
        items.add(SrsRepasoItem(
          srsId: srs.id,
          unidadId: p.unidadId,
          isFlashcard: false,
          itemId: p.id,
          titulo: p.pregunta,
          respuesta: p.respuestaCorrecta,
          conceptoClave: p.conceptoClave,
        ));
      }
    }
    return items;
  }

  Future<List<Logro>> getLogrosRecientes({int limit = 8}) =>
      _db.getLogrosRecientes(limit: limit);
}
