/// Base de datos SQLite local con Drift.
library;

import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [
  Perfil,
  Ciclos,
  Cursos,
  Unidades,
  Materiales,
  Preguntas,
  Flashcards,
  Intentos,
  SrsTarjetas,
  Logros,
  AppMeta,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  // --- Perfil ---

  Future<PerfilData?> getPerfil() => (select(perfil)..limit(1)).getSingleOrNull();

  Future<int> insertPerfil(PerfilCompanion entry) => into(perfil).insert(entry);

  Future<bool> updatePerfil(PerfilCompanion entry) async {
    return update(perfil).replace(entry);
  }

  Future<void> patchPerfil(int id, PerfilCompanion entry) async {
    await (update(perfil)..where((t) => t.id.equals(id))).write(entry);
  }

  // --- Ciclos ---

  Future<List<Ciclo>> getAllCiclos() =>
      (select(ciclos)..orderBy([(t) => OrderingTerm.asc(t.numero)])).get();

  Future<Ciclo?> getCicloByNumero(String numero) =>
      (select(ciclos)..where((t) => t.numero.equals(numero))).getSingleOrNull();

  Future<int> insertCiclo(CiclosCompanion entry) => into(ciclos).insert(entry);

  // --- Cursos ---

  Future<List<Curso>> getCursosByCiclo(int cicloId) =>
      (select(cursos)..where((t) => t.cicloId.equals(cicloId))).get();

  Future<Curso?> getCursoById(int id) =>
      (select(cursos)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<int> insertCurso(CursosCompanion entry) => into(cursos).insert(entry);

  // --- Unidades ---

  Future<List<Unidade>> getUnidadesByCurso(int cursoId) => (select(unidades)
        ..where((t) => t.cursoId.equals(cursoId))
        ..orderBy([(t) => OrderingTerm.asc(t.orden)]))
      .get();

  Future<Unidade?> getUnidadById(int id) =>
      (select(unidades)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<int> insertUnidad(UnidadesCompanion entry) => into(unidades).insert(entry);

  Future<bool> deleteUnidad(int id) =>
      (delete(unidades)..where((t) => t.id.equals(id))).go().then((v) => v > 0);

  // --- Materiales ---

  Future<List<Materiale>> getMaterialesByUnidad(int unidadId) =>
      (select(materiales)..where((t) => t.unidadId.equals(unidadId))).get();

  Future<int> insertMaterial(MaterialesCompanion entry) =>
      into(materiales).insert(entry);

  /// Elimina material y todo lo generado desde él (preguntas, flashcards, SRS, intentos).
  Future<void> deleteMaterial(int materialId) async {
    await transaction(() async {
      final preguntaIds = await (select(preguntas)
            ..where((t) => t.materialId.equals(materialId)))
          .map((p) => p.id)
          .get();

      for (final pid in preguntaIds) {
        await (delete(intentos)..where((t) => t.preguntaId.equals(pid))).go();
        await (delete(srsTarjetas)..where((t) => t.preguntaId.equals(pid))).go();
      }
      await (delete(preguntas)..where((t) => t.materialId.equals(materialId))).go();

      final flashcardIds = await (select(flashcards)
            ..where((t) => t.materialId.equals(materialId)))
          .map((f) => f.id)
          .get();

      for (final fid in flashcardIds) {
        await (delete(intentos)..where((t) => t.flashcardId.equals(fid))).go();
        await (delete(srsTarjetas)..where((t) => t.flashcardId.equals(fid))).go();
      }
      await (delete(flashcards)..where((t) => t.materialId.equals(materialId))).go();

      await (delete(materiales)..where((t) => t.id.equals(materialId))).go();
    });
  }

  // --- Preguntas ---

  Future<List<Pregunta>> getPreguntasByUnidad(int unidadId, {bool soloActivas = true}) {
    return (select(preguntas)
          ..where((t) {
            final byUnidad = t.unidadId.equals(unidadId);
            if (soloActivas) return byUnidad & t.activa.equals(true);
            return byUnidad;
          }))
        .get();
  }

  Future<List<Pregunta>> getPreguntasFalladas(int unidadId) async {
    final preguntasUnidad = await getPreguntasByUnidad(unidadId);
    final falladas = <Pregunta>[];
    for (final p in preguntasUnidad) {
      final listaIntentos = await (select(this.intentos)
            ..where((t) => t.preguntaId.equals(p.id))
            ..orderBy([(t) => OrderingTerm.desc(t.fecha)]))
          .get();
      if (listaIntentos.isNotEmpty && !listaIntentos.first.acerto) falladas.add(p);
    }
    return falladas;
  }

  Future<int> insertPregunta(PreguntasCompanion entry) => into(preguntas).insert(entry);

  Future<bool> updatePregunta(PreguntasCompanion entry) =>
      update(preguntas).replace(entry);

  Future<int> deletePregunta(int id) =>
      (delete(preguntas)..where((t) => t.id.equals(id))).go();

  // --- Flashcards ---

  Future<List<Flashcard>> getFlashcardsByUnidad(int unidadId) =>
      (select(flashcards)..where((t) => t.unidadId.equals(unidadId))).get();

  Future<int> insertFlashcard(FlashcardsCompanion entry) =>
      into(flashcards).insert(entry);

  // --- Intentos ---

  Future<int> insertIntento(IntentosCompanion entry) => into(intentos).insert(entry);

  // --- SRS ---

  Future<List<SrsTarjeta>> getRepasosPendientes() {
    final now = DateTime.now();
    return (select(srsTarjetas)..where((t) => t.proximoRepaso.isSmallerOrEqualValue(now)))
        .get();
  }

  Future<SrsTarjeta?> getSrsByPregunta(int preguntaId) => (select(srsTarjetas)
        ..where((t) => t.preguntaId.equals(preguntaId)))
      .getSingleOrNull();

  Future<SrsTarjeta?> getSrsByFlashcard(int flashcardId) => (select(srsTarjetas)
        ..where((t) => t.flashcardId.equals(flashcardId)))
      .getSingleOrNull();

  Future<int> insertSrs(SrsTarjetasCompanion entry) => into(srsTarjetas).insert(entry);

  Future<bool> updateSrs(SrsTarjeta entry) => update(srsTarjetas).replace(entry);

  // --- Logros ---

  Future<int> insertLogro(LogrosCompanion entry) => into(logros).insert(entry);

  Future<List<Logro>> getLogrosRecientes({int limit = 10}) =>
      (select(logros)
            ..orderBy([(t) => OrderingTerm.desc(t.fecha)])
            ..limit(limit))
          .get();

  // --- Meta ---

  Future<String?> getMeta(String key) async {
    final row = await (select(appMeta)..where((t) => t.key.equals(key)))
        .getSingleOrNull();
    return row?.value;
  }

  Future<void> setMeta(String key, String value) async {
    await into(appMeta).insertOnConflictUpdate(
      AppMetaCompanion(key: Value(key), value: Value(value)),
    );
  }

  // --- Estadísticas debilidades ---

  Future<Map<String, int>> getDebilidadesPorConcepto() async {
    final allIntentos = await select(intentos).get();
    final stats = <String, ({int total, int fallos})>{};

    for (final intento in allIntentos) {
      if (intento.preguntaId == null) continue;
      final p = await (select(preguntas)
            ..where((t) => t.id.equals(intento.preguntaId!)))
          .getSingleOrNull();
      if (p == null) continue;
      final key = p.conceptoClave;
      final current = stats[key] ?? (total: 0, fallos: 0);
      stats[key] = (
        total: current.total + 1,
        fallos: current.fallos + (intento.acerto ? 0 : 1),
      );
    }

    final result = <String, int>{};
    for (final e in stats.entries) {
      if (e.value.fallos > 0) {
        result[e.key] = ((e.value.fallos / e.value.total) * 100).round();
      }
    }
    return result;
  }

  Future<Pregunta?> getPreguntaById(int id) =>
      (select(preguntas)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<Flashcard?> getFlashcardById(int id) =>
      (select(flashcards)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<List<Pregunta>> getPreguntasPorConcepto(String concepto) =>
      (select(preguntas)
            ..where((t) => t.conceptoClave.equals(concepto) & t.activa.equals(true)))
          .get();

  Future<int> countIntentos() async {
    final rows = await select(intentos).get();
    return rows.length;
  }

  Future<int> countIntentosCorrectos() async {
    final rows = await select(intentos).get();
    return rows.where((i) => i.acerto).length;
  }

  Future<int> countPreguntasActivas() async {
    final rows = await (select(preguntas)..where((t) => t.activa.equals(true))).get();
    return rows.length;
  }

  Future<int> countFlashcards() async {
    final rows = await select(flashcards).get();
    return rows.length;
  }

  Future<int> countMateriales() async {
    final rows = await select(materiales).get();
    return rows.length;
  }

  /// Intentos por día en los últimos [dias] días (orden cronológico).
  Future<List<int>> getIntentosPorDia({int dias = 7}) async {
    final now = DateTime.now();
    final counts = List<int>.filled(dias, 0);
    final all = await select(intentos).get();

    for (final intento in all) {
      final d = intento.fecha;
      final diff = now.difference(DateTime(d.year, d.month, d.day)).inDays;
      if (diff >= 0 && diff < dias) {
        counts[dias - 1 - diff]++;
      }
    }
    return counts;
  }

  /// % de aciertos por día (últimos [dias] días).
  Future<List<int>> getPrecisionPorDia({int dias = 7}) async {
    final now = DateTime.now();
    final correct = List<int>.filled(dias, 0);
    final total = List<int>.filled(dias, 0);
    final all = await select(intentos).get();

    for (final intento in all) {
      final d = intento.fecha;
      final diff = now.difference(DateTime(d.year, d.month, d.day)).inDays;
      if (diff >= 0 && diff < dias) {
        final idx = dias - 1 - diff;
        total[idx]++;
        if (intento.acerto) correct[idx]++;
      }
    }

    return List.generate(dias, (i) {
      if (total[i] == 0) return 0;
      return ((correct[i] / total[i]) * 100).round();
    });
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'estudio_ana.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
