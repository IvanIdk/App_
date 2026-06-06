/// Etiqueta de prioridad de curso (alta, muy alta, etc.).
library;

import 'package:flutter/material.dart';

class PriorityBadge extends StatelessWidget {
  const PriorityBadge({super.key, required this.prioridad});

  final String prioridad;

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (prioridad) {
      'muy_alta' => ('Alta prioridad', Colors.deepOrange),
      'alta' => ('Importante', Theme.of(context).colorScheme.primary),
      'media' => ('Media', Colors.blueGrey),
      _ => (null, null),
    };

    if (label == null || color == null) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.only(top: 6),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}
