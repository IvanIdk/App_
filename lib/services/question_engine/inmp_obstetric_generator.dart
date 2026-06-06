/// Flashcards estructuradas para Directiva INMP (alarmas y claves obstétricas).
library;

import '../../data/models/pregunta_generada.dart';
import '../file_parser/text_cleaner.dart';
import 'structured_flashcard_builder.dart';

class InmpObstetricGenerator {
  List<PreguntaGenerada> generate(String text) {
    final t = text.toLowerCase();
    if (!t.contains('inmp') &&
        !t.contains('alarma obstétrica') &&
        !t.contains('clave roja') &&
        !t.contains('emergencia obstétrica')) {
      return [];
    }

    final results = <PreguntaGenerada>[];
    final seen = <String>{};

    _addPreset(results, seen);
    _fromSections(text, results, seen);

    return results;
  }

  void _addPreset(List<PreguntaGenerada> results, Set<String> seen) {
    const presets = [
      (
        '🔔 ¿Qué es la ALARMA OBSTÉTRICA?',
        'Concepto fundamental según Directiva INMP',
        '**Definición:** Presencia de un evento médico grave durante el embarazo, parto o puerperio que compromete la vida de la usuaria en el INMP. Activa respuesta institucional inmediata mediante claves codificadas.',
        'general',
      ),
      (
        '🟥 CLAVE ROJA',
        'Respuesta inmediata ante hemorragia',
        '**Shock hipovolémico** por causa obstétrica (hemorragia severa).\n\n• TA sistólica ≤90 mmHg, taquicardia >100 lpm\n• Palidez, compromiso de conciencia\n• Objetivo: disminuir mortalidad por hemorragia obstétrica',
        'clave_roja',
      ),
      (
        '🟦 CLAVE AZUL',
        'Emergencia hipertensiva del embarazo',
        '**Eclampsia, preeclampsia severa o Síndrome HELLP.**\n\n• Convulsiones o HTA severa en gestante/puérpera\n• Prioriza **sulfato de magnesio** y control de crisis hipertensiva',
        'clave_azul',
      ),
      (
        '🟨 CLAVE AMARILLA',
        'Infección grave materna',
        '**Shock séptico / sepsis severa** de origen obstétrico.\n\n• Aborto infectado, corioamnionitis, endometritis\n• Antibioticoterapia inmediata y reanimación con fluidos',
        'clave_amarilla',
      ),
      (
        '📢 ¿Cómo se activa la Alarma Obstétrica?',
        'Mecanismo de comunicación',
        'Comunicar a **Central Telefónica** y solicitar difusión por **perifoneo** con la palabra: Clave Roja, Clave Azul o Clave Amarilla, indicando el servicio de origen.',
        'general',
      ),
    ];

    for (final p in presets) {
      _addStructured(results, seen, p.$1, p.$2, p.$3, p.$4);
    }
  }

  void _fromSections(String text, List<PreguntaGenerada> results, Set<String> seen) {
    final sections = [
      (RegExp(r'clave\s+roja', caseSensitive: false), '🟥 CLAVE ROJA', 'clave_roja'),
      (RegExp(r'clave\s+azul', caseSensitive: false), '🟦 CLAVE AZUL', 'clave_azul'),
      (RegExp(r'clave\s+amarill[ao]', caseSensitive: false), '🟨 CLAVE AMARILLA', 'clave_amarilla'),
      (RegExp(r'alarma\s+obst[eé]trica', caseSensitive: false), '🔔 ALARMA OBSTÉTRICA', 'general'),
    ];

    for (final (pattern, title, concepto) in sections) {
      final match = pattern.firstMatch(text);
      if (match == null) continue;

      final rest = text.substring(match.start);
      if (rest.isEmpty) continue;

      final skip = (match.end - match.start + 20).clamp(0, rest.length);
      final searchFrom =
          skip < rest.length ? rest.substring(skip) : '';

      final nextHeader = RegExp(
        r'\b(?:clave\s+(?:roja|azul|amarill[ao])|artículo|considerando)\b',
        caseSensitive: false,
      );
      final endMatch =
          searchFrom.isEmpty ? null : nextHeader.firstMatch(searchFrom);

      final bodyEnd = endMatch != null
          ? (skip + endMatch.start).clamp(0, rest.length)
          : rest.length.clamp(0, 900);

      var body = TextCleaner.safeSlice(rest, 0, bodyEnd);

      body = body.replaceAll(RegExp(r'\s+'), ' ').trim();
      if (!TextCleaner.isReadable(body, minLen: 40, maxLen: 900)) continue;

      _addStructured(
        results,
        seen,
        title,
        'Según Directiva INMP',
        body.length > 500 ? '${TextCleaner.safePrefix(body, 497)}…' : body,
        concepto,
      );
    }
  }

  void _addStructured(
    List<PreguntaGenerada> results,
    Set<String> seen,
    String title,
    String subtitle,
    String body,
    String concepto,
  ) {
    final key = '${title.toLowerCase()}|$concepto';
    if (seen.contains(key)) return;
    seen.add(key);

    final card = StructuredFlashcardBuilder.build(
      title: title,
      body: body,
      subtitle: subtitle,
      conceptoClave: concepto,
    );
    if (card != null) results.add(card);
  }
}
