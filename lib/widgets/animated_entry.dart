/// Entrada animada para listas y tarjetas del dashboard.
library;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AnimatedEntry extends StatelessWidget {
  const AnimatedEntry({
    super.key,
    required this.child,
    this.index = 0,
    this.delayMs = 60,
  });

  final Widget child;
  final int index;
  final int delayMs;

  @override
  Widget build(BuildContext context) {
    return child
        .animate()
        .fadeIn(
          duration: 380.ms,
          delay: (index * delayMs).ms,
          curve: Curves.easeOutCubic,
        )
        .slideY(
          begin: 0.08,
          end: 0,
          duration: 420.ms,
          delay: (index * delayMs).ms,
          curve: Curves.easeOutCubic,
        );
  }
}
