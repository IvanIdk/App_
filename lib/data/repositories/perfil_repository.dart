/// Repositorio del perfil de la estudiante.
library;

import 'package:drift/drift.dart';

import '../database/app_database.dart';

class PerfilRepository {
  PerfilRepository(this._db);

  final AppDatabase _db;

  Stream<PerfilData?> watchPerfil() {
    return _db.select(_db.perfil).watchSingleOrNull();
  }

  Future<PerfilData?> getPerfil() => _db.getPerfil();

  Future<void> updateCicloActual(String ciclo) async {
    final p = await _db.getPerfil();
    if (p == null) return;
    await _db.patchPerfil(p.id, PerfilCompanion(cicloActual: Value(ciclo)));
  }

  Future<void> updateMetaDiaria(int minutos) async {
    final p = await _db.getPerfil();
    if (p == null) return;
    await _db.patchPerfil(p.id, PerfilCompanion(metaDiariaMinutos: Value(minutos)));
  }

  Future<void> registrarSesionEstudio(int minutos) async {
    final p = await _db.getPerfil();
    if (p == null) return;

    final hoy = DateTime.now();
    final ultimo = p.ultimoDiaRacha;
    var racha = p.rachaDias;
    var minutosHoy = p.minutosHoy;

    if (ultimo == null) {
      racha = 1;
    } else {
      final diff = hoy.difference(DateTime(ultimo.year, ultimo.month, ultimo.day)).inDays;
      if (diff == 0) {
        minutosHoy += minutos;
      } else if (diff == 1) {
        racha += 1;
        minutosHoy = minutos;
      } else {
        racha = 1;
        minutosHoy = minutos;
      }
    }

    await _db.patchPerfil(
      p.id,
      PerfilCompanion(
        rachaDias: Value(racha),
        minutosHoy: Value(minutosHoy),
        ultimoEstudio: Value(hoy),
        ultimoDiaRacha: Value(hoy),
      ),
    );
  }

  Future<void> toggleTemaOscuro(bool value) async {
    final p = await _db.getPerfil();
    if (p == null) return;
    await _db.patchPerfil(p.id, PerfilCompanion(temaOscuro: Value(value)));
  }
}
