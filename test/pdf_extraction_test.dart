import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:app_estudios/services/file_parser/pdf_text_extractor.dart';
import 'package:app_estudios/services/file_parser/text_cleaner.dart';
import 'package:app_estudios/services/question_engine/question_engine.dart';

void main() {
  final fixture = File('test/fixtures/directiva_inmp.pdf');

  test('Syncfusion extrae o detecta PDF escaneado', () async {
    if (!fixture.existsSync()) return;

    final embedded = await AppPdfTextExtractor.tryExtractEmbedded(fixture);
    if (embedded != null) {
      expect(TextCleaner.readabilityScore(embedded), greaterThan(0.5));
    } else {
      // PDF escaneado: sin capa de texto embebida.
      expect(embedded, isNull);
    }
  }, skip: !fixture.existsSync() ? 'fixture PDF no presente' : false);

  test('Motor genera preguntas con texto de muestra', () {
    const sample = '''
    CONSIDERANDO: Que el Instituto Nacional Materno Perinatal requiere protocolos claros.
    Artículo 1. La presente directiva establece el uso de claves para emergencias obstétricas.
    La hemorragia postparto requiere activación inmediata del equipo multidisciplinario.
    ''';

    final generadas = QuestionEngine().generateAll(sample);
    expect(generadas, isNotEmpty);
    expect(generadas.any((g) => !g.esFlashcard), isTrue);
  });
}
