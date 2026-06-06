/// Técnicas de aprendizaje mostradas en la app (sin IA en nube).
library;

import 'package:flutter/material.dart';

class LearningTechnique {
  const LearningTechnique({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
}

class LearningTechniques {
  LearningTechniques._();

  static const List<LearningTechnique> all = [
    LearningTechnique(
      id: 'srs',
      title: 'Repaso espaciado',
      subtitle: 'SM-2: repasas justo antes de olvidar',
      icon: Icons.schedule_rounded,
      color: Color(0xFF5B8DEF),
    ),
    LearningTechnique(
      id: 'active',
      title: 'Recuperación activa',
      subtitle: 'Flashcards y quiz en lugar de solo leer',
      icon: Icons.psychology_rounded,
      color: Color(0xFF9B6BFF),
    ),
    LearningTechnique(
      id: 'errors',
      title: 'Repaso de errores',
      subtitle: 'Refuerza lo que más fallaste',
      icon: Icons.replay_circle_filled_rounded,
      color: Color(0xFFE67E22),
    ),
    LearningTechnique(
      id: 'pomodoro',
      title: 'Enfoque Pomodoro',
      subtitle: '25 min estudio + 5 min descanso',
      icon: Icons.timer_rounded,
      color: Color(0xFF2ECC71),
    ),
  ];
}
