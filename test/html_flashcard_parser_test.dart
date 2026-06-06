import 'package:app_estudios/services/flashcard_import/html_flashcard_parser.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('parsea bloques flashcard estándar', () {
    const html = '''
<div class="flashcard">
  <div class="front"><strong>¿Qué es la clave roja?</strong><p>INMP</p></div>
  <div class="back"><p>Hemorragia obstétrica con shock hipovolémico.</p></div>
</div>
<div class="flashcard">
  <div class="front"><strong>Clave azul</strong></div>
  <div class="back"><p>Eclampsia y preeclampsia severa.</p></div>
</div>
''';
    final cards = HtmlFlashcardParser.parse(html);
    expect(cards.length, 2);
    expect(cards.first.front, contains('clave roja'));
    expect(cards.first.back, contains('Hemorragia'));
  });

  test('parsea tabla de dos columnas', () {
    const html = '''
<table>
<tr><th>Pregunta</th><th>Respuesta</th></tr>
<tr><td>Definición de SOB</td><td>Síndrome de ovario poliquístico según criterios.</td></tr>
</table>
''';
    final cards = HtmlFlashcardParser.parse(html);
    expect(cards.length, greaterThanOrEqualTo(1));
  });
}
