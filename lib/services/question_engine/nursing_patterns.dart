/// Patrones regex específicos de enfermería (Ciclo 4 UC).
library;

class NursingPatterns {
  NursingPatterns._();

  static final dosis = RegExp(
    r'\b(\d+(?:[.,]\d+)?)\s*(mg|ml|g|UI|mcg|µg|meq|mmol)\b',
    caseSensitive: false,
  );

  static final signosVitales = RegExp(
    r'\b(TA|FC|FR|SatO2|SpO2|temperatura|presión arterial)\b',
    caseSensitive: false,
  );

  static final viasAdmin = RegExp(
    r'\b(oral|IV|IM|SC|subcutánea|intravenosa|intramuscular|tópica|rectal|inhalatoria)\b',
    caseSensitive: false,
  );

  static final definicion = RegExp(
    r'^[\s•\-*]*([A-Za-zÁÉÍÓÚáéíóúñÑ0-9][^:\n]{2,60})\s*[:\-–—]\s*(.+)$',
    multiLine: true,
  );

  static final definicionGuion = RegExp(
    r'^[\s•\-*]*([A-Za-zÁÉÍÓÚáéíóúñÑ][^:\n\-]{2,50})\s+-\s+(.+)$',
    multiLine: true,
  );

  static final definicionEs = RegExp(
    r'^[\s•\-*]*([A-Za-zÁÉÍÓÚáéíóúñÑ][^:\n]{2,55})\s+es\s+(.+)$',
    multiLine: true,
    caseSensitive: false,
  );

  static String detectarConcepto(String oracion) {
    if (dosis.hasMatch(oracion)) return 'farmacia_dosis';
    if (signosVitales.hasMatch(oracion)) return 'signos_vitales';
    if (viasAdmin.hasMatch(oracion)) return 'vias_administracion';
    return 'general';
  }
}
