/// Inicializa la base de datos con plan UC y perfil de Ana.
library;

import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/services.dart';

import '../../config/personalizacion.dart';
import 'database/app_database.dart';

class SeedService {
  SeedService(this._db);

  final AppDatabase _db;

  /// Ejecuta seed solo la primera vez que se abre la app.
  Future<void> seedIfNeeded() async {
    final seeded = await _db.getMeta('seeded');
    if (seeded == 'true') return;

    await _seedPlanUc();
    await _seedPerfil();
    await _db.setMeta('seeded', 'true');
  }

  Future<void> _seedPerfil() async {
    final existing = await _db.getPerfil();
    if (existing != null) return;

    await _db.insertPerfil(
      PerfilCompanion.insert(
        nombre: kNombreEstudiante,
        cicloActual: kCicloActual,
        metaDiariaMinutos: Value(kMetaDiariaMinutos),
      ),
    );
  }

  Future<void> _seedPlanUc() async {
    final raw = await rootBundle.loadString(kPlanUcAssetPath);
    final data = jsonDecode(raw) as Map<String, dynamic>;
    final ciclos = data['ciclos'] as List<dynamic>;

    for (final cicloJson in ciclos) {
      final map = cicloJson as Map<String, dynamic>;
      final cicloId = await _db.insertCiclo(
        CiclosCompanion.insert(
          numero: map['numero'] as String,
          creditos: map['creditos'] as int,
        ),
      );

      final cursos = map['cursos'] as List<dynamic>;
      for (final cursoJson in cursos) {
        final c = cursoJson as Map<String, dynamic>;
        await _db.insertCurso(
          CursosCompanion.insert(
            cicloId: cicloId,
            nombre: c['nombre'] as String,
            creditos: c['creditos'] as int,
            categoria: c['categoria'] as String,
            prioridad: c['prioridad'] as String,
          ),
        );
      }
    }
  }
}
