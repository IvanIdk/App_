/// Genera opción múltiple con distracciones del mismo documento.
library;

import 'dart:math';

import '../../data/models/pregunta_generada.dart';
import '../../core/constants.dart';
import '../file_parser/text_cleaner.dart';
import 'nursing_patterns.dart';

class MultipleChoiceGenerator {
  final _random = Random();

  List<PreguntaGenerada> generate(String text) {
    final oraciones = TextCleaner.extractSentences(text)
        .where((s) => s.length >= 35 && s.length <= 160)
        .toList();

    final terminos = text
        .split(RegExp(r'[\s,;:\.]+'))
        .map((w) => w.replaceAll(RegExp(r'[^\wáéíóúñÁÉÍÓÚÑ]'), ''))
        .where((w) => w.length >= 5 && w.length <= 25)
        .where((w) => TextCleaner.isReadable(w, minLen: 5, maxLen: 25))
        .toSet()
        .toList();

    if (terminos.length < 4) return [];

    final results = <PreguntaGenerada>[];

    for (var i = 0; i < oraciones.length && results.length < 12; i++) {
      final oracion = oraciones[i];
      String? correcta;

      for (final t in terminos) {
        if (oracion.toLowerCase().contains(t.toLowerCase())) {
          correcta = t;
          break;
        }
      }
      if (correcta == null) continue;

      final distracciones = terminos
          .where((t) => t.toLowerCase() != correcta!.toLowerCase())
          .toList()
        ..shuffle(_random);

      if (distracciones.length < 3) continue;

      final opciones = [correcta, ...distracciones.take(3)]..shuffle(_random);

      results.add(
        PreguntaGenerada(
          tipo: TipoPregunta.opcionMultiple,
          pregunta: 'Según el material, identifica el término clave: "$oracion"',
          respuestaCorrecta: correcta,
          opciones: opciones,
          conceptoClave: NursingPatterns.detectarConcepto(oracion),
        ),
      );
    }

    return results;
  }
}
