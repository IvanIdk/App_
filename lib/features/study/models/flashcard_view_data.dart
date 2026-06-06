/// Presentación estructurada de una flashcard (frente / reverso / estilo).
library;

import 'package:flutter/material.dart';

import '../../../data/database/app_database.dart';

enum FlashcardClaveStyle { rojo, azul, amarillo, general }

class FlashcardViewData {
  const FlashcardViewData({
    required this.frontTitle,
    required this.frontSubtitle,
    required this.backBody,
    required this.style,
    this.sourceNote = 'Fuente: material de estudio',
  });

  final String frontTitle;
  final String frontSubtitle;
  final String backBody;
  final FlashcardClaveStyle style;
  final String sourceNote;

  factory FlashcardViewData.fromFlashcard(Flashcard card) {
    final style = _styleFrom(card);
    if (card.frente.contains('|||')) {
      final parts = card.frente.split('|||');
      return FlashcardViewData(
        frontTitle: parts.first.trim(),
        frontSubtitle: parts.length > 1 ? parts[1].trim() : _defaultSubtitle(style),
        backBody: card.reverso.trim(),
        style: style,
      );
    }

    final lines = card.frente
        .split('\n')
        .map((l) => l.trim())
        .where((l) => l.isNotEmpty)
        .toList();

    final title = lines.isNotEmpty ? lines.first : card.frente;
    final subtitle = lines.length > 1
        ? lines.skip(1).join(' ')
        : _guessSubtitle(title, card.reverso);

    return FlashcardViewData(
      frontTitle: _cleanTitle(title),
      frontSubtitle: subtitle,
      backBody: card.reverso.trim(),
      style: style,
    );
  }

  static FlashcardClaveStyle _styleFrom(Flashcard card) {
    final blob = '${card.frente} ${card.reverso} ${card.conceptoClave}'.toLowerCase();
    if (card.conceptoClave == 'clave_roja' || blob.contains('clave roja') || blob.contains('🟥')) {
      return FlashcardClaveStyle.rojo;
    }
    if (card.conceptoClave == 'clave_azul' || blob.contains('clave azul') || blob.contains('🟦')) {
      return FlashcardClaveStyle.azul;
    }
    if (card.conceptoClave == 'clave_amarilla' ||
        blob.contains('clave amarilla') ||
        blob.contains('🟨')) {
      return FlashcardClaveStyle.amarillo;
    }
    return FlashcardClaveStyle.general;
  }

  static String _defaultSubtitle(FlashcardClaveStyle style) => switch (style) {
        FlashcardClaveStyle.rojo => 'Emergencia hemorrágica · INMP',
        FlashcardClaveStyle.azul => 'Emergencia hipertensiva · INMP',
        FlashcardClaveStyle.amarillo => 'Infección grave materna · INMP',
        FlashcardClaveStyle.general => 'Según el material de estudio',
      };

  static String _guessSubtitle(String title, String reverso) {
    final t = title.toLowerCase();
    if (t.contains('clave roja')) return 'Respuesta inmediata ante hemorragia';
    if (t.contains('clave azul')) return 'Emergencia hipertensiva del embarazo';
    if (t.contains('clave amarilla')) return 'Infección grave materna';
    if (t.contains('alarma')) return 'Concepto según directiva INMP';
    if (t.contains('indicación')) return 'Indicaciones del material';
    if (t.contains('tratamiento') || t.contains('manejo')) return 'Manejo y tratamiento';
    if (t.contains('diagnóst')) return 'Diagnóstico / criterios';
    if (t.contains('¿qué es') || t.contains('qué es')) return 'Definición clave';
    if (reverso.length > 100) return 'Concepto del material de estudio';
    return 'Toca la tarjeta para ver la respuesta';
  }

  static String _cleanTitle(String raw) {
    var t = raw.trim();
    if (t.length > 90) t = '${t.substring(0, 87)}…';
    return t;
  }

  Color get borderColor => switch (style) {
        FlashcardClaveStyle.rojo => const Color(0xFFE03A3A),
        FlashcardClaveStyle.azul => const Color(0xFF2C7DA0),
        FlashcardClaveStyle.amarillo => const Color(0xFFE6B422),
        FlashcardClaveStyle.general => const Color(0xFF2C7A6E),
      };
}
