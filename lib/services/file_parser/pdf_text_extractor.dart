/// Extracción de texto embebido en PDF (Syncfusion).
library;

import 'dart:io';

import 'package:syncfusion_flutter_pdf/pdf.dart' as sf;

import 'text_cleaner.dart';

class PdfExtractionException implements Exception {
  PdfExtractionException(this.message);
  final String message;

  @override
  String toString() => message;
}

class AppPdfTextExtractor {
  /// Texto embebido del PDF (no OCR). Null si es escaneado o ilegible.
  static Future<String?> tryExtractEmbedded(File file) async {
    try {
      final text = await _extractSyncfusion(file);
      if (text.trim().isEmpty) return null;

      final cleaned = TextCleaner.clean(text);
      if (cleaned.length < 80 || TextCleaner.readabilityScore(cleaned) < 0.55) {
        return null;
      }
      if (TextCleaner.looksLikeGarbled(
        cleaned.substring(0, cleaned.length.clamp(0, 400)),
      )) {
        return null;
      }
      return cleaned;
    } catch (_) {
      return null;
    }
  }

  /// Extrae texto embebido; lanza si no hay texto utilizable (usar OCR después).
  static Future<String> extract(File file) async {
    final embedded = await tryExtractEmbedded(file);
    if (embedded != null) return embedded;

    throw PdfExtractionException(
      'El PDF no tiene texto seleccionable (puede ser escaneado). '
      'La app aplicará OCR automáticamente o puedes pegar el texto.',
    );
  }

  static Future<String> _extractSyncfusion(File file) async {
    final bytes = await file.readAsBytes();
    final document = sf.PdfDocument(inputBytes: bytes);
    try {
      final extractor = sf.PdfTextExtractor(document);
      var text = extractor.extractText();
      if (text.trim().length < 80) {
        final buffer = StringBuffer();
        for (var i = 0; i < document.pages.count; i++) {
          final pageText = extractor.extractText(
            startPageIndex: i,
            endPageIndex: i,
          );
          if (pageText.trim().isNotEmpty) buffer.writeln(pageText);
        }
        text = buffer.toString();
      }
      return text;
    } finally {
      document.dispose();
    }
  }
}
