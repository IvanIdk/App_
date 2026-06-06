/// Icono y color según categoría del curso UC.
library;

import 'package:flutter/material.dart';

class CursoIconData {
  const CursoIconData({required this.icon, required this.color});

  final IconData icon;
  final Color color;
}

CursoIconData cursoIconFor(String categoria, BuildContext context) {
  final scheme = Theme.of(context).colorScheme;
  return switch (categoria) {
    'farmacia' => CursoIconData(icon: Icons.medication_liquid_rounded, color: Colors.red.shade400),
    'enfermeria' => CursoIconData(icon: Icons.local_hospital_rounded, color: scheme.primary),
    'ciencias_basicas' => CursoIconData(icon: Icons.biotech_rounded, color: Colors.teal),
    'salud_mental' => CursoIconData(icon: Icons.psychology_rounded, color: Colors.indigo),
    'etica' => CursoIconData(icon: Icons.gavel_rounded, color: Colors.brown),
    'practica' => CursoIconData(icon: Icons.medical_services_rounded, color: Colors.orange),
    _ => CursoIconData(icon: Icons.menu_book_rounded, color: scheme.secondary),
  };
}

Widget cursoLeading(String categoria, BuildContext context) {
  final data = cursoIconFor(categoria, context);
  return Container(
    width: 48,
    height: 48,
    decoration: BoxDecoration(
      color: data.color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Icon(data.icon, color: data.color, size: 26),
  );
}
