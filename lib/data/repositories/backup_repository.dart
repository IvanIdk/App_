/// Exportación e importación de backup JSON local.
library;

import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../database/app_database.dart';

class BackupRepository {
  BackupRepository(this._db);

  final AppDatabase _db;

  Future<File> exportBackup() async {
    final perfil = await _db.getPerfil();
    final unidades = await _db.select(_db.unidades).get();
    final materiales = await _db.select(_db.materiales).get();
    final preguntas = await _db.select(_db.preguntas).get();
    final flashcards = await _db.select(_db.flashcards).get();
    final intentos = await _db.select(_db.intentos).get();
    final srs = await _db.select(_db.srsTarjetas).get();
    final logros = await _db.select(_db.logros).get();

    final data = {
      'version': 1,
      'exportedAt': DateTime.now().toIso8601String(),
      'perfil': perfil == null
          ? null
          : {
              'nombre': perfil.nombre,
              'ciclo_actual': perfil.cicloActual,
              'meta_diaria_minutos': perfil.metaDiariaMinutos,
              'racha_dias': perfil.rachaDias,
            },
      'unidades': unidades
          .map((u) => {
                'id': u.id,
                'curso_id': u.cursoId,
                'nombre': u.nombre,
                'orden': u.orden,
              })
          .toList(),
      'materiales': materiales
          .map((m) => {
                'id': m.id,
                'unidad_id': m.unidadId,
                'titulo': m.titulo,
                'ruta_local': m.rutaLocal,
                'tipo': m.tipo,
              })
          .toList(),
      'preguntas_count': preguntas.length,
      'flashcards_count': flashcards.length,
      'intentos_count': intentos.length,
      'srs_count': srs.length,
      'logros_count': logros.length,
    };

    final dir = await getApplicationDocumentsDirectory();
    final fileName =
        'backup_estudio_ana_${DateTime.now().toIso8601String().split('T').first}.json';
    final file = File(p.join(dir.path, fileName));
    await file.writeAsString(const JsonEncoder.withIndent('  ').convert(data));
    return file;
  }

  Future<void> importBackup(File file) async {
    final content = await file.readAsString();
    final data = jsonDecode(content) as Map<String, dynamic>;

    final perfilJson = data['perfil'] as Map<String, dynamic>?;
    if (perfilJson != null) {
      final p = await _db.getPerfil();
      if (p != null) {
        await _db.patchPerfil(
          p.id,
          PerfilCompanion(
            nombre: Value(perfilJson['nombre'] as String? ?? p.nombre),
            cicloActual: Value(perfilJson['ciclo_actual'] as String? ?? p.cicloActual),
            metaDiariaMinutos:
                Value(perfilJson['meta_diaria_minutos'] as int? ?? p.metaDiariaMinutos),
            rachaDias: Value(perfilJson['racha_dias'] as int? ?? p.rachaDias),
          ),
        );
      }
    }
  }
}
