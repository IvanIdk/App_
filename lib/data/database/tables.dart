/// Definición de tablas Drift para almacenamiento local.
library;

import 'package:drift/drift.dart';

/// Perfil único de la estudiante.
class Perfil extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nombre => text()();
  TextColumn get cicloActual => text()();
  IntColumn get metaDiariaMinutos => integer().withDefault(const Constant(30))();
  IntColumn get rachaDias => integer().withDefault(const Constant(0))();
  IntColumn get minutosHoy => integer().withDefault(const Constant(0))();
  DateTimeColumn get ultimoEstudio =>
      dateTime().nullable()();
  DateTimeColumn get ultimoDiaRacha =>
      dateTime().nullable()();
  BoolColumn get temaOscuro => boolean().withDefault(const Constant(false))();
}

/// Ciclos académicos del plan UC (01-10).
class Ciclos extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get numero => text()();
  IntColumn get creditos => integer()();
}

/// Cursos por ciclo.
class Cursos extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get cicloId => integer().references(Ciclos, #id)();
  TextColumn get nombre => text()();
  IntColumn get creditos => integer()();
  TextColumn get categoria => text()();
  TextColumn get prioridad => text()();
}

/// Unidades creadas manualmente por la estudiante.
class Unidades extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get cursoId => integer().references(Cursos, #id)();
  TextColumn get nombre => text()();
  IntColumn get orden => integer().withDefault(const Constant(0))();
}

/// Material de estudio subido (PDF, TXT, DOCX).
class Materiales extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get unidadId => integer().references(Unidades, #id)();
  TextColumn get titulo => text()();
  TextColumn get rutaLocal => text()();
  TextColumn get tipo => text()();
  TextColumn get textoExtraido => text()();
  DateTimeColumn get fechaSubida =>
      dateTime().withDefault(currentDateAndTime)();
}

/// Preguntas generadas o editadas manualmente.
class Preguntas extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get materialId => integer().references(Materiales, #id)();
  IntColumn get unidadId => integer().references(Unidades, #id)();
  TextColumn get tipo => text()();
  TextColumn get pregunta => text()();
  TextColumn get opcionesJson => text().nullable()();
  TextColumn get respuestaCorrecta => text()();
  TextColumn get explicacion => text().nullable()();
  TextColumn get conceptoClave => text().withDefault(const Constant('general'))();
  TextColumn get dificultad => text().withDefault(const Constant('media'))();
  BoolColumn get activa => boolean().withDefault(const Constant(true))();
  BoolColumn get editadaPorUsuario =>
      boolean().withDefault(const Constant(false))();
}

/// Flashcards independientes o generadas.
class Flashcards extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get materialId => integer().nullable().references(Materiales, #id)();
  IntColumn get unidadId => integer().references(Unidades, #id)();
  TextColumn get frente => text()();
  TextColumn get reverso => text()();
  TextColumn get conceptoClave => text().withDefault(const Constant('general'))();
}

/// Registro de respuestas en quizzes.
class Intentos extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get preguntaId => integer().nullable().references(Preguntas, #id)();
  IntColumn get flashcardId =>
      integer().nullable().references(Flashcards, #id)();
  BoolColumn get acerto => boolean()();
  TextColumn get respuestaDada => text().nullable()();
  DateTimeColumn get fecha =>
      dateTime().withDefault(currentDateAndTime)();
}

/// Datos SM-2 para repaso espaciado.
class SrsTarjetas extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get preguntaId => integer().nullable().references(Preguntas, #id)();
  IntColumn get flashcardId =>
      integer().nullable().references(Flashcards, #id)();
  RealColumn get intervaloDias => real().withDefault(const Constant(1))();
  RealColumn get easeFactor => real().withDefault(const Constant(2.5))();
  IntColumn get repeticiones => integer().withDefault(const Constant(0))();
  DateTimeColumn get proximoRepaso =>
      dateTime().withDefault(currentDateAndTime)();
}

/// Logros y celebraciones.
class Logros extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get tipo => text()();
  DateTimeColumn get fecha =>
      dateTime().withDefault(currentDateAndTime)();
  TextColumn get metadataJson => text().nullable()();
}

/// Flag de seed inicial del plan UC.
class AppMeta extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}
