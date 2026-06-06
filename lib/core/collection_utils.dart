/// Utilidades de listas reutilizadas en parsers e importadores.
library;

/// Elimina duplicados conservando el primer elemento de cada clave.
///
/// Ejemplo: evitar dos flashcards con el mismo frente al importar HTML.
List<T> dedupeByKey<T>(Iterable<T> items, String Function(T item) keyBuilder) {
  final seen = <String>{};
  final out = <T>[];
  for (final item in items) {
    if (seen.add(keyBuilder(item))) out.add(item);
  }
  return out;
}
