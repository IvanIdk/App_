/// Genera preguntas de completar espacios (cloze).
library;

import '../../data/models/pregunta_generada.dart';
import '../../core/constants.dart';
import '../file_parser/text_cleaner.dart';
import 'nursing_patterns.dart';

class ClozeGenerator {
  List<PreguntaGenerada> generate(String text) {
    final oraciones = TextCleaner.extractSentences(text)
        .where((s) => s.length >= 30 && s.length <= 180)
        .toList();

    final keywords = <String>[];
    for (final match in NursingPatterns.dosis.allMatches(text)) {
      keywords.add(match.group(0)!);
    }
    for (final match in NursingPatterns.viasAdmin.allMatches(text)) {
      keywords.add(match.group(0)!);
    }

    final palabras = text
        .split(RegExp(r'\s+'))
        .where((w) => w.length > 6)
        .map((w) => w.replaceAll(RegExp(r'[^\wáéíóúñÁÉÍÓÚÑ]'), ''))
        .where((w) => w.length > 6)
        .toSet()
        .toList();

    keywords.addAll(palabras.take(10));

    final results = <PreguntaGenerada>[];
    final used = <String>{};

    for (final oracion in oraciones) {
      if (results.length >= 10) break;

      for (final kw in keywords) {
        if (used.contains(kw.toLowerCase())) continue;
        if (!oracion.toLowerCase().contains(kw.toLowerCase())) continue;

        final pattern = RegExp(RegExp.escape(kw), caseSensitive: false);
        final pregunta = oracion.replaceFirst(pattern, '______');
        if (pregunta == oracion) continue;

        used.add(kw.toLowerCase());
        results.add(
          PreguntaGenerada(
            tipo: TipoPregunta.completar,
            pregunta: pregunta,
            respuestaCorrecta: kw,
            conceptoClave: NursingPatterns.detectarConcepto(oracion),
          ),
        );
        break;
      }
    }

    return results;
  }
}
