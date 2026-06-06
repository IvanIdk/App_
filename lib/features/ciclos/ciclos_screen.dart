/// Lista de todos los ciclos académicos UC.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../config/personalizacion.dart';
import '../../core/app_decorations.dart';
import '../../core/strings.dart';
import '../../data/database/app_database.dart';
import '../../providers/app_providers.dart';
import '../../widgets/app_list_tile.dart';
import '../../widgets/app_loading.dart';
import '../../widgets/gradient_header.dart';
import 'curso_list_screen.dart';

class CiclosScreen extends ConsumerStatefulWidget {
  const CiclosScreen({super.key, this.embedded = false});

  final bool embedded;

  @override
  ConsumerState<CiclosScreen> createState() => _CiclosScreenState();
}

class _CiclosScreenState extends ConsumerState<CiclosScreen> {
  List<Ciclo> _ciclos = [];
  String _cicloActual = kCicloActual;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final repo = ref.read(cicloRepositoryProvider);
    final perfil = await ref.read(perfilRepositoryProvider).getPerfil();
    final ciclos = await repo.getCiclos();
    if (mounted) {
      setState(() {
        _ciclos = ciclos;
        _cicloActual = perfil?.cicloActual ?? kCicloActual;
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: AppLoading(message: AppStrings.procesando));
    }

    final content = ListView.builder(
      padding: AppDecorations.pagePadding,
      itemCount: _ciclos.length,
      itemBuilder: (context, index) {
        final ciclo = _ciclos[index];
        final isActual = ciclo.numero == _cicloActual;

        return AppListTile(
          highlighted: isActual,
          title: '${AppStrings.ciclo} ${ciclo.numero}',
          subtitle:
              '${ciclo.creditos} ${AppStrings.creditos}${isActual ? ' · Tu ciclo actual' : ''}',
          leading: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: isActual
                  ? Theme.of(context).colorScheme.primary
                  : Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                ciclo.numero,
                style: TextStyle(
                  color: isActual ? Colors.white : Theme.of(context).colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          onTap: () async {
            final cursos = await ref.read(cicloRepositoryProvider).getCursosByCiclo(ciclo.id);
            if (!context.mounted) return;
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CursoListScreen(ciclo: ciclo, cursos: cursos),
              ),
            );
          },
        );
      },
    );

    if (widget.embedded) {
      return Column(
        children: [
          GradientHeader(
            title: AppStrings.ciclos,
            subtitle: 'Plan de estudios UC · Enfermería',
          ),
          Expanded(child: content),
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.ciclos)),
      body: content,
    );
  }
}
