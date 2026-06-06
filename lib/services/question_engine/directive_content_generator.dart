/// Genera tarjetas y V/F desde directivas (artículos, considerandos, claves).
library;

import '../../core/constants.dart';
import '../../data/models/pregunta_generada.dart';
import '../file_parser/text_cleaner.dart';
import 'nursing_patterns.dart';
import 'structured_flashcard_builder.dart';

class DirectiveContentGenerator {
  List<PreguntaGenerada> generate(String text) {
    final results = <PreguntaGenerada>[];
    final seen = <String>{};

    _fromArticulos(text, results, seen);
    _fromConsiderandos(text, results, seen);
    _fromClaves(text, results, seen);
    _fromParagraphs(text, results, seen);

    return results;
  }

  void _fromArticulos(
    String text,
    List<PreguntaGenerada> results,
    Set<String> seen,
  ) {
    final pattern = RegExp(
      r'(?:Artículo|ART[ÍI]CULO)\s*(\d+)\s*[°\.:\-]?\s*(.+?)(?=(?:Artículo|ART[ÍI]CULO)\s*\d+|$)',
      caseSensitive: false,
      dotAll: true,
    );

    for (final match in pattern.allMatches(text)) {
      final num = match.group(1)!;
      final body = match.group(2)!.replaceAll(RegExp(r'\s+'), ' ').trim();
      if (!TextCleaner.isReadable(body, minLen: 30, maxLen: 700)) continue;

      final frente = 'Artículo $num — ¿Qué establece?';
      _addFlashcard(results, seen, frente, body);
      _addTrueFalse(results, seen, body, 'Artículo $num');
    }
  }

  void _fromConsiderandos(
    String text,
    List<PreguntaGenerada> results,
    Set<String> seen,
  ) {
    final pattern = RegExp(
      r'CONSIDERANDO[^:]*:\s*(.+?)(?=CONSIDERANDO|Artículo|ART[ÍI]CULO|$)',
      caseSensitive: false,
      dotAll: true,
    );

    var n = 1;
    for (final match in pattern.allMatches(text)) {
      final body = match.group(1)!.replaceAll(RegExp(r'\s+'), ' ').trim();
      if (!TextCleaner.isReadable(body, minLen: 35, maxLen: 600)) continue;

      final frente = 'Considerando $n — punto clave';
      _addFlashcard(results, seen, frente, body);
      _addTrueFalse(results, seen, body, 'Considerando $n');
      n++;
    }
  }

  void _fromClaves(
    String text,
    List<PreguntaGenerada> results,
    Set<String> seen,
  ) {
    final patterns = [
      RegExp(
        r'(?:Clave|CLAVE)\s*(\d+)\s*[:\.\-]?\s*(.+?)(?=(?:Clave|CLAVE)\s*\d+|$)',
        caseSensitive: false,
        dotAll: true,
      ),
      RegExp(
        r'(?:clave|CLAVE)\s+(de\s+)?([A-Za-zÁÉÍÓÚáéíóúñ\s]{3,40})\s*[:\-]\s*(.+?)(?=\n|Clave|clave|$)',
        caseSensitive: false,
        dotAll: true,
      ),
    ];

    for (final pattern in patterns) {
      for (final match in pattern.allMatches(text)) {
        String frente;
        String body;
        if (match.groupCount >= 3 && match.group(3) != null) {
          frente = 'Clave: ${match.group(2)!.trim()}';
          body = match.group(3)!.replaceAll(RegExp(r'\s+'), ' ').trim();
        } else {
          frente = 'Clave ${match.group(1)}';
          body = match.group(2)!.replaceAll(RegExp(r'\s+'), ' ').trim();
        }
        if (!TextCleaner.isReadable(body, minLen: 15, maxLen: 400)) continue;
        _addFlashcard(results, seen, frente, body);
      }
    }
  }

  void _fromParagraphs(
    String text,
    List<PreguntaGenerada> results,
    Set<String> seen,
  ) {
    for (final para in TextCleaner.extractParagraphs(text)) {
      if (para.length > 350) continue;
      final lines = para.split(RegExp(r'[.!?]\s+')).where(TextCleaner.isReadable).toList();
      if (lines.isEmpty) continue;

      final frente = lines.first.length > 100
          ? '${lines.first.substring(0, 97)}...'
          : lines.first;
      final reverso = lines.length > 1
          ? lines.skip(1).take(2).join(' ')
          : para;

      if (TextCleaner.isReadable(frente) && TextCleaner.isReadable(reverso)) {
        _addFlashcard(results, seen, frente, reverso);
      }
    }
  }

  void _addFlashcard(
    List<PreguntaGenerada> results,
    Set<String> seen,
    String frente,
    String reverso,
  ) {
    final key = '${frente.toLowerCase()}|${reverso.substring(0, reverso.length.clamp(0, 40))}';
    if (seen.contains(key)) return;
    if (!TextCleaner.isReadable(frente, minLen: 8, maxLen: 120)) return;
    if (!TextCleaner.isReadable(reverso, minLen: 15, maxLen: 500)) return;
    seen.add(key);

    final card = StructuredFlashcardBuilder.build(
      title: frente,
      body: reverso,
      subtitle: _subtitleFor(frente),
      conceptoClave: _conceptoFrom(frente, reverso),
      emoji: _emojiFor(frente),
    );
    if (card != null) results.add(card);
  }

  String _conceptoFrom(String frente, String reverso) {
    final blob = '$frente $reverso'.toLowerCase();
    if (blob.contains('clave roja') || blob.contains('🟥')) return 'clave_roja';
    if (blob.contains('clave azul') || blob.contains('🟦')) return 'clave_azul';
    if (blob.contains('clave amarilla') || blob.contains('🟨')) return 'clave_amarilla';
    return NursingPatterns.detectarConcepto(reverso);
  }

  String? _emojiFor(String frente) {
    final t = frente.toLowerCase();
    if (t.contains('artículo')) return '📜';
    if (t.contains('considerando')) return '📋';
    if (t.contains('clave')) return '🔑';
    return null;
  }

  String _subtitleFor(String title) {
    final t = title.toLowerCase();
    if (t.contains('clave roja')) return 'Emergencia hemorrágica';
    if (t.contains('clave azul')) return 'Emergencia hipertensiva';
    if (t.contains('clave amarilla')) return 'Sepsis / infección grave';
    if (t.contains('artículo')) return 'Según la directiva';
    if (t.contains('considerando')) return 'Fundamento normativo';
    return 'Según el material';
  }

  void _addTrueFalse(
    List<PreguntaGenerada> results,
    Set<String> seen,
    String oracion,
    String tag,
  ) {
    if (!TextCleaner.isReadable(oracion, minLen: 30, maxLen: 250)) return;
    final key = 'vf:$tag';
    if (seen.contains(key)) return;
    seen.add(key);

    results.add(
      PreguntaGenerada(
        tipo: TipoPregunta.verdaderoFalso,
        pregunta: oracion,
        respuestaCorrecta: 'verdadero',
        explicacion: 'Según el material de estudio ($tag).',
        conceptoClave: NursingPatterns.detectarConcepto(oracion),
      ),
    );
  }
}
