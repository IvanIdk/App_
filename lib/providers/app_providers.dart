/// Inyección de dependencias con **Riverpod**.
///
/// Las pantallas no crean `AppDatabase()` directamente: usan
/// `ref.read(materialRepositoryProvider)` etc.
///
/// Cadena típica:
/// `databaseProvider` → repositorios → servicios (OCR, motor de preguntas).
///
/// Documentación general: `lib/GUIA_DESARROLLADOR.md`.
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/database/app_database.dart';
import '../data/repositories/analytics_repository.dart';
import '../data/repositories/backup_repository.dart';
import '../data/repositories/ciclo_repository.dart';
import '../data/repositories/estudio_repository.dart';
import '../data/repositories/material_repository.dart';
import '../data/repositories/perfil_repository.dart';
import '../data/seed_service.dart';
import '../services/file_parser/file_parser_service.dart';
import '../services/file_parser/ocr_service.dart';
import '../services/question_engine/question_engine.dart';
import '../services/srs/sm2_service.dart';

/// Base de datos SQLite (única instancia por sesión de app).
final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

/// Carga inicial del plan UC y perfil si es la primera vez.
final seedServiceProvider = Provider<SeedService>((ref) {
  return SeedService(ref.watch(databaseProvider));
});

final perfilRepositoryProvider = Provider<PerfilRepository>((ref) {
  return PerfilRepository(ref.watch(databaseProvider));
});

final cicloRepositoryProvider = Provider<CicloRepository>((ref) {
  return CicloRepository(ref.watch(databaseProvider));
});

/// Subida de archivos, generación de preguntas y guardado.
final materialRepositoryProvider = Provider<MaterialRepository>((ref) {
  return MaterialRepository(
    ref.watch(databaseProvider),
    ref.watch(fileParserServiceProvider),
    ref.watch(questionEngineProvider),
  );
});

/// Estadísticas para el panel de progreso.
final analyticsRepositoryProvider = Provider<AnalyticsRepository>((ref) {
  return AnalyticsRepository(ref.watch(databaseProvider));
});

/// Quiz, flashcards, intentos y repaso SRS.
final estudioRepositoryProvider = Provider<EstudioRepository>((ref) {
  return EstudioRepository(
    ref.watch(databaseProvider),
    ref.watch(sm2ServiceProvider),
  );
});

final backupRepositoryProvider = Provider<BackupRepository>((ref) {
  return BackupRepository(ref.watch(databaseProvider));
});

/// OCR local (ML Kit) para PDF escaneados e imágenes.
final ocrServiceProvider = Provider<OcrService>((ref) {
  final ocr = OcrService();
  ref.onDispose(ocr.dispose);
  return ocr;
});

/// Lee PDF, DOCX, TXT, imágenes; delega OCR si hace falta.
final fileParserServiceProvider = Provider<FileParserService>((ref) {
  return FileParserService(ocr: ref.watch(ocrServiceProvider));
});

/// Genera preguntas desde texto sin usar APIs de IA en la nube.
final questionEngineProvider = Provider<QuestionEngine>((ref) {
  return QuestionEngine();
});

/// Algoritmo SM-2 para fechas de próximo repaso.
final sm2ServiceProvider = Provider<Sm2Service>((ref) {
  return Sm2Service();
});

/// Bloquea la UI hasta que el seed del plan UC terminó.
final appInitProvider = FutureProvider<void>((ref) async {
  await ref.watch(seedServiceProvider).seedIfNeeded();
});
