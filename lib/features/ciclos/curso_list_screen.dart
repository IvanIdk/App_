/// Lista de cursos dentro de un ciclo académico.
library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/app_decorations.dart';
import '../../core/strings.dart';
import '../../data/database/app_database.dart';
import '../../widgets/app_list_tile.dart';
import '../../widgets/curso_icon.dart';
import '../../widgets/gradient_header.dart';
import '../../widgets/priority_badge.dart';
import 'curso_screen.dart';

class CursoListScreen extends StatelessWidget {
  const CursoListScreen({
    super.key,
    required this.ciclo,
    required this.cursos,
  });

  final Ciclo ciclo;
  final List<Curso> cursos;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        systemOverlayStyle: SystemUiOverlayStyle.light,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          GradientHeader(
            title: '${AppStrings.ciclo} ${ciclo.numero}',
            subtitle: '${cursos.length} cursos · ${ciclo.creditos} ${AppStrings.creditos}',
          ),
          Expanded(
            child: ListView.builder(
              padding: AppDecorations.pagePadding,
              itemCount: cursos.length,
              itemBuilder: (context, index) {
                final curso = cursos[index];
                return AppListTile(
                  title: curso.nombre,
                  subtitle: '${curso.creditos} ${AppStrings.creditos}',
                  leading: cursoLeading(curso.categoria, context),
                  footer: PriorityBadge(prioridad: curso.prioridad),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CursoScreen(
                          curso: curso,
                          cicloNumero: ciclo.numero,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
