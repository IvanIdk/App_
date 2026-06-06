import 'package:app_estudios/core/constants.dart';
import 'package:app_estudios/services/flashcard_import/html_quiz_parser.dart';
import 'package:app_estudios/services/flashcard_import/html_study_import_parser.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('parsea opción múltiple HTML', () {
    const html = '''
<div class="pregunta" data-tipo="opcion_multiple">
  <p class="enunciado">¿Cuál es la clave roja?</p>
  <ul class="opciones">
    <li data-correcta="true">Hemorragia obstétrica</li>
    <li>Eclampsia</li>
    <li>Sepsis</li>
    <li>Fiebre</li>
  </ul>
</div>
''';
    final items = HtmlQuizParser.parse(html);
    expect(items.length, 1);
    expect(items.first.tipo, TipoPregunta.opcionMultiple);
    expect(items.first.opciones.length, greaterThanOrEqualTo(4));
    expect(items.first.respuestaCorrecta, 'Hemorragia obstétrica');
  });

  test('parsea verdadero/falso HTML', () {
    const html = '''
<div class="pregunta" data-tipo="verdadero_falso" data-correcta="verdadero">
  <p class="enunciado">La alarma obstétrica activa respuesta institucional.</p>
</div>
''';
    final items = HtmlQuizParser.parse(html);
    expect(items.length, 1);
    expect(items.first.tipo, TipoPregunta.verdaderoFalso);
    expect(items.first.respuestaCorrecta, 'verdadero');
  });

  test('combina flashcards y quiz', () {
    const html = '''
<div class="flashcard">
  <div class="front"><strong>Tema</strong></div>
  <div class="back"><p>Definición</p></div>
</div>
<div class="pregunta" data-tipo="verdadero_falso" data-correcta="falso">
  <p class="enunciado">Pregunta de prueba suficientemente larga.</p>
</div>
''';
    final all = HtmlStudyImportParser.parse(html);
    expect(all.where((e) => e.esFlashcard).length, 1);
    expect(all.where((e) => !e.esFlashcard).length, 1);
  });
}
