/// Utilidades compartidas para parsear HTML de importación IA.
library;

import 'package:html/dom.dart';

/// Quita nodos que no aportan texto útil (scripts, estilos).
void stripUnsafeHtmlNodes(Document doc) {
  for (final el in doc.querySelectorAll('script, style, noscript')) {
    el.remove();
  }
}
