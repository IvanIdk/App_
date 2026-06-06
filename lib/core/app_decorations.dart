/// Constantes visuales compartidas (radios, sombras, gradientes).
library;

import 'package:flutter/material.dart';

import '../config/personalizacion.dart';
import '../config/theme.dart';

class AppDecorations {
  AppDecorations._();

  static const radiusSm = 12.0;
  static const radiusMd = 16.0;
  static const radiusLg = 24.0;
  static const pagePadding = EdgeInsets.fromLTRB(20, 8, 20, 24);

  static LinearGradient primaryGradient(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final secondary = colorFromHex(kColorAcento);
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        primary,
        Color.lerp(primary, secondary, 0.35)!,
      ],
    );
  }

  static BoxShadow softShadow(Color color) => BoxShadow(
        color: color.withValues(alpha: 0.12),
        blurRadius: 20,
        offset: const Offset(0, 8),
      );

  static BoxDecoration surfaceCard(BuildContext context, {Color? accent}) {
    final scheme = Theme.of(context).colorScheme;
    return BoxDecoration(
      color: scheme.surface,
      borderRadius: BorderRadius.circular(radiusMd),
      border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.5)),
      boxShadow: [softShadow(scheme.primary)],
    );
  }

  static BoxDecoration accentCard(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          scheme.primaryContainer.withValues(alpha: 0.95),
          scheme.secondaryContainer.withValues(alpha: 0.7),
        ],
      ),
      borderRadius: BorderRadius.circular(radiusMd),
      border: Border.all(color: scheme.primary.withValues(alpha: 0.15)),
    );
  }
}
