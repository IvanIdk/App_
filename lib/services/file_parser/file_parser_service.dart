/// Convierte archivos subidos en **texto plano** para el motor de preguntas.
///
/// PDF: primero texto embebido (Syncfusion); si es escaneado → [OcrService] con pdfx + ML Kit.
/// Imágenes: OCR. DOCX: descomprime XML interno. TXT/MD/CSV: lectura directa.
///
/// Formatos: ver [SupportedFormats].
library;

import 'dart:io';

import 'package:archive/archive.dart';
import 'package:xml/xml.dart';

import '../../core/supported_formats.dart';
import 'ocr_service.dart';
import 'pdf_text_extractor.dart';
import 'text_cleaner.dart';

class FileParserService {
  FileParserService({OcrService? ocr}) : _ocr = ocr ?? OcrService();

  final OcrService _ocr;

  /// Detecta tipo y extrae texto plano del archivo.
  Future<String> extractText(
    File file, {
    void Function(int current, int total)? onOcrPageProgress,
  }) async {
    final ext = getFileType(file.path);
    switch (ext) {
      case 'pdf':
        return _extractPdf(file, onOcrPageProgress: onOcrPageProgress);
      case 'docx':
        return _extractDocx(file);
      default:
        if (SupportedFormats.isPlainText(ext)) {
          return _extractPlainText(file, ext);
        }
        if (SupportedFormats.isImage(ext)) {
          return _ocr.recognizeImageFile(file);
        }
        throw UnsupportedError(
          'Formato .$ext no soportado. Usa: ${SupportedFormats.displayLabel}',
        );
    }
  }

  String getFileType(String path) {
    return path.split('.').last.toLowerCase();
  }

  bool isImage(String path) => SupportedFormats.isImage(getFileType(path));

  Future<String> _extractPlainText(File file, String ext) async {
    var raw = await file.readAsString();
    if (ext == 'rtf') {
      raw = raw
          .replaceAll(RegExp(r'\\[a-z]+\d*\s?'), ' ')
          .replaceAll(RegExp(r'[{}]'), '');
    }
    if (ext == 'csv') {
      raw = raw.replaceAll(',', ' ').replaceAll(';', ' ');
    }
    return TextCleaner.clean(raw);
  }

  Future<String> _extractPdf(
    File file, {
    void Function(int current, int total)? onOcrPageProgress,
  }) async {
    final embedded = await AppPdfTextExtractor.tryExtractEmbedded(file);
    if (embedded != null && TextCleaner.readabilityScore(embedded) >= 0.72) {
      return embedded;
    }

    try {
      final ocrText = await _ocr.recognizePdfFile(
        file,
        onPageProgress: onOcrPageProgress,
      );
      if (embedded != null &&
          TextCleaner.readabilityScore(embedded) > TextCleaner.readabilityScore(ocrText)) {
        return embedded;
      }
      return ocrText;
    } on PdfExtractionException {
      if (embedded != null && embedded.length >= 80) return embedded;
      rethrow;
    }
  }

  Future<String> _extractDocx(File file) async {
    final bytes = await file.readAsBytes();
    final archive = ZipDecoder().decodeBytes(bytes);
    final documentFile = archive.files.firstWhere(
      (f) => f.name == 'word/document.xml',
      orElse: () => throw FormatException('DOCX inválido'),
    );
    final xml = XmlDocument.parse(String.fromCharCodes(documentFile.content));
    final buffer = StringBuffer();
    for (final node in xml.findAllElements('w:t')) {
      buffer.write(node.innerText);
      buffer.write(' ');
    }
    return TextCleaner.clean(buffer.toString());
  }
}
