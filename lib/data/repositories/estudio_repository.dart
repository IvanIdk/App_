/// Capa de negocio para **estudiar** (quiz, flashcards, SRS).
///
/// - [getPreguntasParaQuiz]: según modo (quiz, errores, simulacro 30 preguntas)
/// - [registrarRespuestaPregunta] / [registrarRespuestaFlashcard]: guarda intento + actualiza SM-2
/// - [getDebilidades]: % de fallos por concepto clave
///
/// Usado por `quiz_session_screen`, `flashcard_session_screen`, `srs_review_screen`.
library;

import 'dart:convert';
import 'dart:math';

import 'package:drift/drift.dart';

import '../../core/constants.dart';
import '../database/app_database.dart';
import '../../services/srs/sm2_service.dart';

enum ModoEstudio { flashcards, quiz, repasoErrores, simulacro }

class EstudioRepository {
  EstudioRepository(this._db, this._sm2);

  final AppDatabase _db;
  final Sm2Service _sm2;
  final _random = Random();

  Future<List<SrsTarjeta>> getRepasosPendientes() => _db.getRepasosPendientes();

  Future<int> countRepasosPendientes() async {
    final list = await _db.getRepasosPendientes();
    return list.length;
  }

  Future<List<Pregunta>> getPreguntasParaQuiz(
    int unidadId, {
    ModoEstudio modo = ModoEstudio.quiz,
    int? limite,
  }) async {
    List<Pregunta> preguntas;

    switch (modo) {
      case ModoEstudio.repasoErrores:
        preguntas = await _db.getPreguntasFalladas(unidadId);
      case ModoEstudio.simulacro:
        preguntas = await _db.getPreguntasByUnidad(unidadId);
        preguntas.shuffle(_random);
        return preguntas.take(limite ?? 30).toList();
      default:
        preguntas = await _db.getPreguntasByUnidad(unidadId);
    }

    preguntas = preguntas.where((p) => p.tipo != TipoPregunta.flashcard).toList();
    preguntas.shuffle(_random);
    if (limite != null) return preguntas.take(limite).toList();
    return preguntas;
  }

  Future<List<Flashcard>> getFlashcards(int unidadId) =>
      _db.getFlashcardsByUnidad(unidadId);

  Future<void> registrarRespuestaPregunta({
    required int preguntaId,
    required bool acerto,
    String? respuestaDada,
  }) async {
    await _db.insertIntento(
      IntentosCompanion.insert(
        preguntaId: Value(preguntaId),
        acerto: acerto,
        respuestaDada: Value(respuestaDada),
      ),
    );
    await _sm2.actualizarPregunta(_db, preguntaId, acerto);
  }

  Future<void> registrarRespuestaFlashcard({
    required int flashcardId,
    required bool acerto,
  }) async {
    await _db.insertIntento(
      IntentosCompanion.insert(
        flashcardId: Value(flashcardId),
        acerto: acerto,
      ),
    );
    await _sm2.actualizarFlashcard(_db, flashcardId, acerto);
  }

  Future<void> registrarLogroQuiz(int scorePercent, int unidadId) async {
    final tipo = scorePercent >= 100
        ? TipoLogro.quizPerfecto
        : scorePercent >= 70
            ? TipoLogro.quizAprobado
            : null;
    if (tipo == null) return;

    await _db.insertLogro(
      LogrosCompanion.insert(
        tipo: tipo,
        metadataJson: Value(jsonEncode({
          'score': scorePercent,
          'unidadId': unidadId,
        })),
      ),
    );
  }

  Future<Map<String, int>> getDebilidades() => _db.getDebilidadesPorConcepto();

  Future<List<Pregunta>> getPreguntasPorConcepto(String concepto) =>
      _db.getPreguntasPorConcepto(concepto);

  List<String> parseOpciones(Pregunta p) {
    if (p.opcionesJson == null) return [];
    final decoded = jsonDecode(p.opcionesJson!) as List<dynamic>;
    return decoded.cast<String>();
  }
}
