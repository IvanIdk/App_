/// Repositorio de ciclos, cursos y unidades.
library;

import 'package:drift/drift.dart';

import '../database/app_database.dart';

class CicloRepository {
  CicloRepository(this._db);

  final AppDatabase _db;

  Future<List<Ciclo>> getCiclos() => _db.getAllCiclos();

  Future<Ciclo?> getCicloByNumero(String numero) => _db.getCicloByNumero(numero);

  Future<List<Curso>> getCursosByCiclo(int cicloId) =>
      _db.getCursosByCiclo(cicloId);

  Future<Curso?> getCursoById(int id) => _db.getCursoById(id);

  Future<List<Unidade>> getUnidadesByCurso(int cursoId) =>
      _db.getUnidadesByCurso(cursoId);

  Future<Unidade?> getUnidadById(int id) => _db.getUnidadById(id);

  Future<int> crearUnidad(int cursoId, String nombre) async {
    final unidades = await _db.getUnidadesByCurso(cursoId);
    return _db.insertUnidad(
      UnidadesCompanion.insert(
        cursoId: cursoId,
        nombre: nombre,
        orden: Value(unidades.length + 1),
      ),
    );
  }

  Future<bool> eliminarUnidad(int id) => _db.deleteUnidad(id);

  /// Obtiene ciclo completo con cursos para el ciclo actual del perfil.
  Future<({Ciclo ciclo, List<Curso> cursos})?> getCicloActualConCursos(
    String numeroCiclo,
  ) async {
    final ciclo = await _db.getCicloByNumero(numeroCiclo);
    if (ciclo == null) return null;
    final cursos = await _db.getCursosByCiclo(ciclo.id);
    return (ciclo: ciclo, cursos: cursos);
  }
}
