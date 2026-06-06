/// Construye flashcards con título, subtítulo y reverso formateado (cualquier material).
library;

import '../../core/constants.dart';
import '../../core/flashcard_format.dart';
import '../../data/models/pregunta_generada.dart';
import '../file_parser/text_cleaner.dart';
import 'nursing_patterns.dart';

class StructuredFlashcardBuilder {
  StructuredFlashcardBuilder._();

  static PreguntaGenerada? build({
    required String title,
    required String body,
    String? subtitle,
    String? conceptoClave,
    String? emoji,
  }) {
    final cleanBody = _formatBody(body.trim());
    final cleanTitle = _formatTitle(title.trim(), emoji: emoji);

    if (cleanTitle.length < 4) return null;
    if (!TextCleaner.isReadable(cleanTitle, minLen: 4, maxLen: 120, minScore: 0.75)) {
      return null;
    }
    if (!TextCleaner.isReadable(cleanBody, minLen: 12, maxLen: 520, minScore: 0.72)) {
      return null;
    }
    if (TextCleaner.looksLikeGarbled(cleanBody)) return null;

    final sub = subtitle ?? _inferSubtitle(cleanTitle, cleanBody);
    final concepto = conceptoClave ?? NursingPatterns.detectarConcepto('$cleanTitle $cleanBody');

    return PreguntaGenerada(
      tipo: TipoPregunta.flashcard,
      pregunta: cleanTitle,
      respuestaCorrecta: cleanBody,
      frenteFlashcard: FlashcardFormat.encodeFrente(cleanTitle, sub),
      reversoFlashcard: cleanBody,
      conceptoClave: concepto,
    );
  }

  static String _formatTitle(String raw, {String? emoji}) {
    var t = raw.replaceAll(RegExp(r'\s+'), ' ').trim();
    t = t.replaceAll(RegExp(r'^[\d\.\)\-\•\s]+'), '');

    if (t.length > 85) {
      t = '${t.substring(0, 82)}…';
    }

    final prefix = emoji != null && !t.startsWith(emoji) ? '$emoji ' : '';

    if (t.contains('?') || t.contains('¿')) {
      return '$prefix${t.startsWith('¿') ? t : '¿$t'}';
    }

    final lower = t.toLowerCase();
    if (lower.startsWith('definición de') ||
        lower.startsWith('concepto de') ||
        lower.startsWith('qué es') ||
        lower.startsWith('cuál es')) {
      return '$prefix${t.startsWith('¿') ? t : '¿$t?'}';
    }

    if (t.length <= 55 && !_looksLikeSentence(t)) {
      return '${prefix}¿Qué es $t?';
    }

    if (t.length <= 70) {
      return '${prefix}¿$t?';
    }

    return '$prefix$t';
  }

  static bool _looksLikeSentence(String t) {
    final words = t.split(' ').length;
    return words >= 8;
  }

  static String _inferSubtitle(String title, String body) {
    final blob = '${title.toLowerCase()} ${body.toLowerCase()}';
    if (blob.contains('indicación') || blob.contains('indicaciones')) {
      return 'Indicaciones según el material';
    }
    if (blob.contains('contraindic') || blob.contains('efecto adverso')) {
      return 'Precauciones y contraindicaciones';
    }
    if (blob.contains('diagnóst') || blob.contains('criterio')) {
      return 'Diagnóstico / criterios';
    }
    if (blob.contains('tratamiento') || blob.contains('manejo') || blob.contains('intervención')) {
      return 'Tratamiento y manejo';
    }
    if (blob.contains('fisiopat') || blob.contains('etiolog') || blob.contains('causa')) {
      return 'Etiología y fisiopatología';
    }
    if (blob.contains('dosis') || blob.contains(' mg') || blob.contains(' ml')) {
      return 'Farmacología / dosis';
    }
    if (blob.contains('definición') || title.contains('¿Qué es')) {
      return 'Definición clave';
    }
    if (blob.contains('procedimiento') || blob.contains('técnica') || blob.contains('paso')) {
      return 'Procedimiento';
    }
    return 'Según el material de estudio';
  }

  static String _formatBody(String body) {
    var b = body.replaceAll(RegExp(r'\s+'), ' ').trim();

    if (b.length > 480) {
      final sentences = b.split(RegExp(r'(?<=[.!?])\s+')).where((s) => s.length > 15).toList();
      if (sentences.length >= 2) {
        b = sentences.take(3).join('\n\n');
      } else {
        b = '${b.substring(0, 477)}…';
      }
    }

    if (!b.contains('\n') && b.length > 120) {
      final parts = b.split(RegExp(r'(?<=[.!?])\s+')).where((p) => p.length > 20).toList();
      if (parts.length >= 2) {
        return parts.map((p) => '• $p').join('\n');
      }
    }

    final colon = b.indexOf(':');
    if (colon > 0 && colon < 60 && !b.startsWith('**')) {
      final head = b.substring(0, colon).trim();
      final tail = b.substring(colon + 1).trim();
      if (head.length >= 3 && tail.length >= 10) {
        return '**$head:** $tail';
      }
    }

    return b;
  }
}
