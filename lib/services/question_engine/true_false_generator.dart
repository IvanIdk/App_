/// Genera preguntas verdadero/falso desde oraciones del material.
library;

import '../../data/models/pregunta_generada.dart';
import '../../core/constants.dart';
import '../file_parser/text_cleaner.dart';
import 'nursing_patterns.dart';

class TrueFalseGenerator {
  List<PreguntaGenerada> generate(String text) {
    var oraciones = TextCleaner.extractSentences(text);
    if (oraciones.isEmpty) {
      oraciones = TextCleaner.extractLines(text)
          .where((l) => l.length >= 30 && l.length <= 220)
          .toList();
    }
    final results = <PreguntaGenerada>[];
    var count = 0;

    for (final oracion in oraciones) {
      if (count >= 15) break;
      if (!TextCleaner.isReadable(oracion, minLen: 30, maxLen: 220)) continue;

      final concepto = NursingPatterns.detectarConcepto(oracion);

      results.add(
        PreguntaGenerada(
          tipo: TipoPregunta.verdaderoFalso,
          pregunta: oracion,
          respuestaCorrecta: 'verdadero',
          explicacion: 'Según el material de estudio.',
          conceptoClave: concepto,
        ),
      );
      count++;

      final falsa = _makeFalse(oracion);
      if (falsa != null && count < 15) {
        results.add(
          PreguntaGenerada(
            tipo: TipoPregunta.verdaderoFalso,
            pregunta: falsa,
            respuestaCorrecta: 'falso',
            explicacion: 'Esta afirmación fue modificada respecto al material.',
            conceptoClave: concepto,
          ),
        );
        count++;
      }
    }

    return results;
  }

  String? _makeFalse(String oracion) {
    final replacements = {
      RegExp(r'\boral\b', caseSensitive: false): 'intravenosa',
      RegExp(r'\bintravenosa\b', caseSensitive: false): 'oral',
      RegExp(r'\bverdadero\b', caseSensitive: false): 'falso',
      RegExp(r'\baumenta\b', caseSensitive: false): 'disminuye',
      RegExp(r'\bdisminuye\b', caseSensitive: false): 'aumenta',
      RegExp(r'\bpositivo\b', caseSensitive: false): 'negativo',
    };

    for (final entry in replacements.entries) {
      if (entry.key.hasMatch(oracion)) {
        return oracion.replaceFirst(entry.key, entry.value);
      }
    }

    if (RegExp(r'\b\d+\b').hasMatch(oracion)) {
      return oracion.replaceFirstMapped(RegExp(r'\b(\d+)\b'), (m) {
        final n = int.tryParse(m.group(1)!);
        return n != null ? '${n + 1}' : m.group(0)!;
      });
    }

    return null;
  }
}
