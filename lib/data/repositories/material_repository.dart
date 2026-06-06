/// Capa de negocio para **materiales de estudio**.
///
/// Flujos:
/// - [uploadAndGenerate]: archivo → texto → [QuestionEngine] → lista para revisar
/// - [prepareHtmlStudyImport]: HTML de DeepSeek → flashcards + quiz
/// - [guardarPreguntasGeneradas]: persiste lo que el usuario marca en revisión
/// - [deleteMaterial]: borra material y preguntas/flashcards asociadas
library;

import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../database/app_database.dart';
import '../models/pregunta_generada.dart';
import '../../services/file_parser/file_parser_service.dart';
import '../../services/file_parser/pdf_text_extractor.dart';
import '../../services/file_parser/text_cleaner.dart';
import '../../services/flashcard_import/html_study_import_parser.dart';
import '../../services/question_engine/question_engine.dart';

class MaterialRepository {
  MaterialRepository(this._db, this._parser, this._engine);

  final AppDatabase _db;
  final FileParserService _parser;
  final QuestionEngine _engine;
  final _uuid = const Uuid();

  Future<Materiale?> getMaterialById(int id) async {
    return (_db.select(_db.materiales)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  /// Copia archivo a almacenamiento local y extrae texto.
  Future<({
    Materiale material,
    List<PreguntaGenerada> generadas,
    double calidadTexto,
  })> uploadAndGenerate({
    required File sourceFile,
    required int unidadId,
    required String titulo,
    String? textoManual,
    void Function(int current, int total)? onOcrPageProgress,
  }) async {
    final dir = await getApplicationDocumentsDirectory();
    final materialesDir = Directory(p.join(dir.path, 'materiales'));
    if (!await materialesDir.exists()) {
      await materialesDir.create(recursive: true);
    }

    final ext = _parser.getFileType(sourceFile.path);
    final destPath = p.join(materialesDir.path, '${_uuid.v4()}.$ext');
    await sourceFile.copy(destPath);

    String texto;
    try {
      texto = await _parser.extractText(
        File(destPath),
        onOcrPageProgress: onOcrPageProgress,
      );
    } on PdfExtractionException {
      final manual = textoManual?.trim() ?? '';
      if (manual.length < 80) rethrow;
      texto = TextCleaner.clean(manual);
    }

    final manual = textoManual?.trim();
    if (manual != null && manual.length >= 80) {
      final manualClean = TextCleaner.clean(manual);
      if (TextCleaner.readabilityScore(manualClean) >=
          TextCleaner.readabilityScore(texto)) {
        texto = manualClean;
      }
    }

    final calidad = TextCleaner.readabilityScore(texto);
    List<PreguntaGenerada> generadas;
    try {
      generadas = _engine.generateAll(texto);
    } catch (e, _) {
      throw Exception(
        'Error al generar preguntas tras extraer el texto: $e. '
        'Si el PDF es escaneado, espera a que termine el OCR o pega el texto manualmente.',
      );
    }

    final materialId = await _db.insertMaterial(
      MaterialesCompanion.insert(
        unidadId: unidadId,
        titulo: titulo,
        rutaLocal: destPath,
        tipo: ext,
        textoExtraido: texto,
      ),
    );

    final material = await getMaterialById(materialId);
    return (material: material!, generadas: generadas, calidadTexto: calidad);
  }

  /// Importa flashcards y preguntas de quiz desde HTML (DeepSeek, etc.).
  Future<({
    Materiale material,
    List<PreguntaGenerada> generadas,
  })> prepareHtmlStudyImport({
    required int unidadId,
    required String titulo,
    required String html,
  }) async {
    final generadas = HtmlStudyImportParser.parse(html);
    if (generadas.isEmpty) {
      throw Exception(
        'No se detectó contenido en el HTML. '
        'Incluye class="flashcard" y/o class="pregunta" con data-tipo '
        '(opcion_multiple, verdadero_falso). Usa el prompt copiable en la pantalla.',
      );
    }

    final materialId = await _db.insertMaterial(
      MaterialesCompanion.insert(
        unidadId: unidadId,
        titulo: titulo.trim().isEmpty ? 'Material HTML (IA)' : titulo.trim(),
        rutaLocal: 'import-html://${_uuid.v4()}',
        tipo: 'html',
        textoExtraido: TextCleaner.clean(
          html.length > 8000 ? html.substring(0, 8000) : html,
        ),
      ),
    );

    final material = await getMaterialById(materialId);
    return (material: material!, generadas: generadas);
  }

  /// Persiste preguntas seleccionadas tras revisión.
  Future<void> guardarPreguntasGeneradas({
    required int materialId,
    required int unidadId,
    required List<PreguntaGenerada> preguntas,
  }) async {
    for (final pg in preguntas) {
      if (pg.esFlashcard) {
        await _db.insertFlashcard(
          FlashcardsCompanion.insert(
            materialId: Value(materialId),
            unidadId: unidadId,
            frente: pg.frenteFlashcard ?? pg.pregunta,
            reverso: pg.reversoFlashcard ?? pg.respuestaCorrecta,
            conceptoClave: Value(pg.conceptoClave),
          ),
        );
      } else {
        await _db.insertPregunta(
          PreguntasCompanion.insert(
            materialId: materialId,
            unidadId: unidadId,
            tipo: pg.tipo,
            pregunta: pg.pregunta,
            opcionesJson: pg.opciones.isEmpty
                ? const Value.absent()
                : Value(jsonEncode(pg.opciones)),
            respuestaCorrecta: pg.respuestaCorrecta,
            explicacion: Value(pg.explicacion),
            conceptoClave: Value(pg.conceptoClave),
          ),
        );
      }
    }
  }

  Future<List<Materiale>> getMaterialesByUnidad(int unidadId) =>
      _db.getMaterialesByUnidad(unidadId);

  Future<List<Pregunta>> getPreguntasByUnidad(int unidadId) =>
      _db.getPreguntasByUnidad(unidadId);

  Future<List<Flashcard>> getFlashcardsByUnidad(int unidadId) =>
      _db.getFlashcardsByUnidad(unidadId);

  Future<void> togglePreguntaActiva(int id, bool activa) async {
    final p = await (_db.select(_db.preguntas)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (p == null) return;
    await _db.updatePregunta(
      PreguntasCompanion(
        id: Value(p.id),
        materialId: Value(p.materialId),
        unidadId: Value(p.unidadId),
        tipo: Value(p.tipo),
        pregunta: Value(p.pregunta),
        respuestaCorrecta: Value(p.respuestaCorrecta),
        activa: Value(activa),
      ),
    );
  }

  Future<void> deletePregunta(int id) => _db.deletePregunta(id);

  /// Elimina un material, sus preguntas/flashcards asociadas y el archivo local.
  Future<void> deleteMaterial(int materialId) async {
    final material = await getMaterialById(materialId);
    if (material == null) return;

    await _db.deleteMaterial(materialId);

    try {
      final file = File(material.rutaLocal);
      if (await file.exists()) {
        await file.delete();
      }
    } catch (_) {
      // El registro en BD ya se eliminó; fallo al borrar archivo no es crítico.
    }
  }
}
