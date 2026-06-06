/// Algoritmo SM-2 para repetición espaciada.
library;

import 'dart:math';

import 'package:drift/drift.dart';

import '../../data/database/app_database.dart';

class Sm2Result {
  const Sm2Result({
    required this.intervaloDias,
    required this.easeFactor,
    required this.repeticiones,
    required this.proximoRepaso,
  });

  final double intervaloDias;
  final double easeFactor;
  final int repeticiones;
  final DateTime proximoRepaso;
}

class Sm2Service {
  Sm2Result calcular({
    required double intervaloActual,
    required double easeFactor,
    required int repeticiones,
    required bool acerto,
  }) {
    final calidad = acerto ? 4 : 1;
    var ef = easeFactor;
    var rep = repeticiones;
    var intervalo = intervaloActual;

    ef = max(1.3, ef + (0.1 - (5 - calidad) * (0.08 + (5 - calidad) * 0.02)));

    if (calidad < 3) {
      rep = 0;
      intervalo = 1;
    } else {
      rep += 1;
      if (rep == 1) {
        intervalo = 1;
      } else if (rep == 2) {
        intervalo = 3;
      } else {
        intervalo = (intervalo * ef).roundToDouble();
      }
    }

    return Sm2Result(
      intervaloDias: intervalo,
      easeFactor: ef,
      repeticiones: rep,
      proximoRepaso: DateTime.now().add(Duration(days: intervalo.round())),
    );
  }

  Future<void> actualizarPregunta(AppDatabase db, int preguntaId, bool acerto) async {
    final existing = await db.getSrsByPregunta(preguntaId);
    if (existing == null) {
      final result = calcular(
        intervaloActual: 1,
        easeFactor: 2.5,
        repeticiones: 0,
        acerto: acerto,
      );
      await db.insertSrs(
        SrsTarjetasCompanion(
          preguntaId: Value(preguntaId),
          intervaloDias: Value(result.intervaloDias),
          easeFactor: Value(result.easeFactor),
          repeticiones: Value(result.repeticiones),
          proximoRepaso: Value(result.proximoRepaso),
        ),
      );
      return;
    }

    final result = calcular(
      intervaloActual: existing.intervaloDias,
      easeFactor: existing.easeFactor,
      repeticiones: existing.repeticiones,
      acerto: acerto,
    );

    await db.updateSrs(
      existing.copyWith(
        intervaloDias: result.intervaloDias,
        easeFactor: result.easeFactor,
        repeticiones: result.repeticiones,
        proximoRepaso: result.proximoRepaso,
      ),
    );
  }

  Future<void> actualizarFlashcard(AppDatabase db, int flashcardId, bool acerto) async {
    final existing = await db.getSrsByFlashcard(flashcardId);
    if (existing == null) {
      final result = calcular(
        intervaloActual: 1,
        easeFactor: 2.5,
        repeticiones: 0,
        acerto: acerto,
      );
      await db.insertSrs(
        SrsTarjetasCompanion(
          flashcardId: Value(flashcardId),
          intervaloDias: Value(result.intervaloDias),
          easeFactor: Value(result.easeFactor),
          repeticiones: Value(result.repeticiones),
          proximoRepaso: Value(result.proximoRepaso),
        ),
      );
      return;
    }

    final result = calcular(
      intervaloActual: existing.intervaloDias,
      easeFactor: existing.easeFactor,
      repeticiones: existing.repeticiones,
      acerto: acerto,
    );

    await db.updateSrs(
      existing.copyWith(
        intervaloDias: result.intervaloDias,
        easeFactor: result.easeFactor,
        repeticiones: result.repeticiones,
        proximoRepaso: result.proximoRepaso,
      ),
    );
  }
}
