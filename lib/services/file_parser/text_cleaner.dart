/// Limpia y valida texto extraído de PDF (suele traer símbolos basura).
library;

class TextCleaner {
  TextCleaner._();

  /// Recorte seguro (evita RangeError si end > length).
  static String safePrefix(String text, int maxLen) {
    if (text.isEmpty || maxLen <= 0) return '';
    return text.substring(0, maxLen.clamp(0, text.length));
  }

  /// substring(start, end) con índices acotados.
  static String safeSlice(String text, int start, [int? end]) {
    if (text.isEmpty) return text;
    final s = start.clamp(0, text.length);
    final e = (end ?? text.length).clamp(s, text.length);
    return text.substring(s, e);
  }

  /// Normaliza texto crudo de PDF/Word antes del motor de preguntas.
  static String clean(String raw) {
    if (raw.isEmpty) return raw;

    var text = raw
        .replaceAll('\r\n', '\n')
        .replaceAll('\r', '\n')
        .replaceAll('\u0000', '')
        .replaceAll(RegExp(r'[\x00-\x08\x0B\x0C\x0E-\x1F]'), ' ');

    // Unir palabras partidas al final de línea (extra común en PDF).
    text = text.replaceAllMapped(
      RegExp(r'([a-záéíóúñ])\s*\n\s*([a-záéíóúñ])', caseSensitive: false),
      (m) => '${m.group(1)} ${m.group(2)}',
    );

    text = text.replaceAll(RegExp(r'[ \t]+'), ' ');
    text = text.replaceAll(RegExp(r'\n{3,}'), '\n\n');
    text = text.replaceAll(RegExp(r' *\n *'), '\n');

    // Quitar caracteres sueltos típicos de PDF corrupto.
    text = text.replaceAll(RegExp(r'[\[\]{}|\\<>@#$^&*~`]+'), ' ');

    return text.trim();
  }

  /// Detecta bloques con muchas “palabras” sin vocales o con símbolos.
  static bool looksLikeGarbled(String text) {
    final words = text.split(RegExp(r'\s+')).where((w) => w.length >= 3).toList();
    if (words.length < 4) return false;

    var suspicious = 0;
    for (final w in words) {
      if (!RegExp(r'[aeiouáéíóúAEIOUÁÉÍÓÚ]').hasMatch(w)) suspicious++;
      if (RegExp(r'[^\wáéíóúñÁÉÍÓÚÑ.,;:%()\-]').hasMatch(w)) suspicious++;
    }
    return suspicious / words.length > 0.4;
  }

  /// 0–1: proporción de caracteres legibles (letras, números, puntuación española).
  static double readabilityScore(String text) {
    if (text.isEmpty) return 0;
    final chars = text.runes.toList();
    var ok = 0;
    for (final c in chars) {
      final ch = String.fromCharCode(c);
      if (RegExp(r'[a-zA-ZáéíóúñÁÉÍÓÚÑ0-9\s.,;:%()\-–—°¿?¡!/\n"]').hasMatch(ch)) {
        ok++;
      }
    }
    return ok / chars.length;
  }

  static bool isReadable(
    String text, {
    double minScore = 0.78,
    int minLen = 12,
    int maxLen = 600,
  }) {
    final t = text.trim();
    if (t.length < minLen || t.length > maxLen) return false;
    if (readabilityScore(t) < minScore) return false;
    if (looksLikeGarbled(t)) return false;
    // Rechazar líneas con demasiados símbolos raros seguidos.
    if (RegExp(r'[^\w\s.,;:%()\-áéíóúñÁÉÍÓÚÑ]{4,}').hasMatch(t)) return false;
    final letters = RegExp(r'[a-zA-ZáéíóúñÁÉÍÓÚÑ]').allMatches(t).length;
    return letters >= 8;
  }

  /// Oraciones útiles para V/F y opción múltiple.
  static List<String> extractSentences(String text) {
    final cleaned = clean(text);
    final parts = cleaned.split(RegExp(r'(?<=[.!?])\s+|\n+'));
    final out = <String>[];
    final seen = <String>{};

    for (final part in parts) {
      final s = part.trim().replaceAll(RegExp(r'\s+'), ' ');
      if (!isReadable(s, minLen: 25, maxLen: 280)) continue;
      final key = s.toLowerCase();
      if (seen.contains(key)) continue;
      seen.add(key);
      out.add(s);
    }
    return out;
  }

  /// Bloques separados por línea en blanco (directivas, considerandos).
  static List<String> extractParagraphs(String text) {
    return clean(text)
        .split(RegExp(r'\n\s*\n'))
        .map((p) => p.replaceAll(RegExp(r'\s+'), ' ').trim())
        .where((p) => isReadable(p, minLen: 40, maxLen: 800))
        .toList();
  }

  /// Líneas individuales legibles.
  static List<String> extractLines(String text) {
    return clean(text)
        .split('\n')
        .map((l) => l.replaceAll(RegExp(r'\s+'), ' ').trim())
        .where((l) => isReadable(l, minLen: 20, maxLen: 220))
        .toList();
  }

  /// Versión con umbrales más bajos (texto ya validado a nivel documento).
  static List<String> extractSentencesRelaxed(String text) {
    final cleaned = clean(text);
    final parts = cleaned.split(RegExp(r'(?<=[.!?])\s+|\n+'));
    final out = <String>[];
    final seen = <String>{};

    for (final part in parts) {
      final s = part.trim().replaceAll(RegExp(r'\s+'), ' ');
      if (!isReadable(s, minLen: 20, maxLen: 300, minScore: 0.72)) continue;
      final key = s.toLowerCase();
      if (seen.contains(key)) continue;
      seen.add(key);
      out.add(s);
    }
    return out;
  }

  static List<String> extractLinesRelaxed(String text) {
    return clean(text)
        .split('\n')
        .map((l) => l.replaceAll(RegExp(r'\s+'), ' ').trim())
        .where((l) => isReadable(l, minLen: 18, maxLen: 280, minScore: 0.72))
        .toList();
  }
}
