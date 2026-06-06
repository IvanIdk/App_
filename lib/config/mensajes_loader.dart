/// Carga y expone mensajes motivacionales desde JSON.
///
/// Lee [kMensajesAssetPath], ignora la clave `_comentarios` y ofrece
/// métodos tipados para que la UI no parse JSON directamente.
library;

import 'dart:convert';
import 'dart:math';

import 'package:flutter/services.dart';

import 'personalizacion.dart';

class MensajesLoader {
  MensajesLoader._();

  static Map<String, dynamic>? _cache;
  static final _random = Random();

  /// Carga el JSON una sola vez en memoria.
  static Future<void> init() async {
    if (_cache != null) return;
    final raw = await rootBundle.loadString(kMensajesAssetPath);
    _cache = jsonDecode(raw) as Map<String, dynamic>;
  }

  static Map<String, dynamic> get _data {
    if (_cache == null) {
      throw StateError('MensajesLoader.init() debe llamarse antes de usar mensajes.');
    }
    return _cache!;
  }

  /// Reemplaza {nombre} por el nombre de la estudiante.
  static String _format(String template, String nombre) {
    return template.replaceAll('{nombre}', nombre);
  }

  static String _pickList(String key, String nombre) {
    final list = _data[key];
    if (list is! List || list.isEmpty) return '';
    final template = list[_random.nextInt(list.length)] as String;
    return _format(template, nombre);
  }

  /// Mensaje de bienvenida según hora del día.
  static String mensajeBienvenida(String nombre) {
    final hour = DateTime.now().hour;
    if (hour < 12) return _pickList('bienvenida_manana', nombre);
    if (hour < 18) return _pickList('bienvenida_tarde', nombre);
    return _pickList('bienvenida_noche', nombre);
  }

  /// Mensaje antes de iniciar un quiz.
  static String mensajeAntesQuiz() {
    return _pickList('antes_quiz', kNombreEstudiante);
  }

  /// Mensaje según puntaje del quiz (0-100).
  static String mensajePostQuiz(int scorePercent, String nombre) {
    if (scorePercent >= 100) return _pickList('despues_aprobado_100', nombre);
    if (scorePercent >= kUmbralCelebracion) {
      return _pickList('despues_aprobado_70', nombre);
    }
    return _pickList('despues_fallido', nombre);
  }

  /// Mensaje por racha de días consecutivos estudiando.
  static String? mensajeRacha(int dias) {
    final rachas = _data['racha_dias'];
    if (rachas is! Map) return null;
    final msg = rachas['$dias'];
    if (msg is String) return msg;
    return null;
  }

  /// Mensaje personalizado aleatorio (los que tú escribes).
  static String mensajePersonalizado() {
    return _pickList('personalizados', kNombreEstudiante);
  }
}
