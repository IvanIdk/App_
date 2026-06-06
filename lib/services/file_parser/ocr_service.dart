/// OCR local en el dispositivo (Google ML Kit). Sin enviar datos a la nube.
library;

import 'dart:io';

import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:pdfx/pdfx.dart';
import 'package:uuid/uuid.dart';

import 'pdf_text_extractor.dart';
import 'text_cleaner.dart';

/// Máximo de páginas a procesar con OCR (evita bloqueos en PDFs enormes).
const int kOcrMaxPages = 35;

class OcrService {
  OcrService() : _recognizer = TextRecognizer(script: TextRecognitionScript.latin);

  final TextRecognizer _recognizer;
  final _uuid = const Uuid();

  void dispose() => _recognizer.close();

  /// OCR de una foto (JPG/PNG).
  Future<String> recognizeImageFile(File file) async {
    final input = InputImage.fromFilePath(file.path);
    final result = await _recognizer.processImage(input);
    final text = TextCleaner.clean(result.text);
    if (text.length < 30) {
      throw PdfExtractionException(
        'No se detectó texto en la imagen. Usa una foto nítida y con buena luz.',
      );
    }
    return text;
  }

  /// Renderiza cada página del PDF y aplica OCR (PDF escaneado).
  Future<String> recognizePdfFile(
    File file, {
    void Function(int current, int total)? onPageProgress,
  }) async {
    final doc = await PdfDocument.openFile(file.path);
    try {
      final total = doc.pagesCount;
      final limit = total > kOcrMaxPages ? kOcrMaxPages : total;
      final buffer = StringBuffer();

      for (var pageNumber = 1; pageNumber <= limit; pageNumber++) {
        onPageProgress?.call(pageNumber, limit);
        final page = await doc.getPage(pageNumber);
        try {
          if (page.width <= 0 || page.height <= 0) continue;

          const renderWidth = 1600.0;
          final renderHeight = page.height * renderWidth / page.width;
          final rendered = await page.render(
            width: renderWidth,
            height: renderHeight,
            format: PdfPageImageFormat.jpeg,
            quality: 92,
          );
          if (rendered == null) continue;

          final pageText = await _ocrJpegBytes(rendered.bytes);
          if (pageText.trim().isNotEmpty) {
            buffer.writeln(pageText);
          }
        } finally {
          await page.close();
        }
      }

      if (total > kOcrMaxPages) {
        buffer.writeln(
          '\n[Nota: OCR aplicado solo a las primeras $kOcrMaxPages páginas de $total.]',
        );
      }

      final text = TextCleaner.clean(buffer.toString());
      if (text.length < 80 || TextCleaner.readabilityScore(text) < 0.45) {
        throw PdfExtractionException(
          'OCR no obtuvo suficiente texto. Prueba una foto más nítida o pega el texto manualmente.',
        );
      }
      return text;
    } finally {
      await doc.close();
    }
  }

  Future<String> _ocrJpegBytes(List<int> jpegBytes) async {
    final tempDir = await getTemporaryDirectory();
    final jpegPath = p.join(tempDir.path, 'ocr_${_uuid.v4()}.jpg');
    final jpegFile = File(jpegPath);

    try {
      await jpegFile.writeAsBytes(jpegBytes);
      final input = InputImage.fromFilePath(jpegPath);
      final result = await _recognizer.processImage(input);
      return result.text;
    } finally {
      if (await jpegFile.exists()) {
        await jpegFile.delete();
      }
    }
  }
}
