/// Chip de logro reciente.
library;

import 'package:flutter/material.dart';

import '../../core/constants.dart';

class AchievementChip extends StatelessWidget {
  const AchievementChip({super.key, required this.tipo, required this.fecha});

  final String tipo;
  final DateTime fecha;

  @override
  Widget build(BuildContext context) {
    final (icon, label, color) = _info(tipo);
    final scheme = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: scheme.onSurface,
                    ),
              ),
              Text(
                _formatDate(fecha),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                      fontSize: 10,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  (IconData, String, Color) _info(String tipo) {
    switch (tipo) {
      case TipoLogro.quizPerfecto:
        return (Icons.emoji_events_rounded, 'Quiz perfecto', Colors.amber.shade700);
      case TipoLogro.quizAprobado:
        return (Icons.verified_rounded, 'Quiz aprobado', Colors.teal);
      default:
        return (Icons.star_rounded, 'Logro', Colors.deepPurple);
    }
  }

  String _formatDate(DateTime d) {
    final now = DateTime.now();
    final diff = now.difference(d).inDays;
    if (diff == 0) return 'Hoy';
    if (diff == 1) return 'Ayer';
    return 'Hace $diff días';
  }
}
