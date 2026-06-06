/// Pantalla de cursos con CRUD de unidades.
library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/app_decorations.dart';
import '../../core/strings.dart';
import '../../data/database/app_database.dart';
import '../../providers/app_providers.dart';
import '../../widgets/app_list_tile.dart';
import '../../widgets/app_loading.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/gradient_header.dart';
import 'unidad_screen.dart';

class CursoScreen extends ConsumerStatefulWidget {
  const CursoScreen({
    super.key,
    required this.curso,
    required this.cicloNumero,
  });

  final Curso curso;
  final String cicloNumero;

  @override
  ConsumerState<CursoScreen> createState() => _CursoScreenState();
}

class _CursoScreenState extends ConsumerState<CursoScreen> {
  List<Unidade> _unidades = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await ref.read(cicloRepositoryProvider).getUnidadesByCurso(widget.curso.id);
    if (mounted) {
      setState(() {
        _unidades = list;
        _loading = false;
      });
    }
  }

  Future<void> _crearUnidad() async {
    final controller = TextEditingController();
    final nombre = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(AppStrings.nuevaUnidad),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: AppStrings.nombreUnidad),
          autofocus: true,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text(AppStrings.cancelar)),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            child: const Text(AppStrings.crear),
          ),
        ],
      ),
    );

    if (nombre == null || nombre.isEmpty) return;
    await ref.read(cicloRepositoryProvider).crearUnidad(widget.curso.id, nombre);
    await _load();
  }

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
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _crearUnidad,
        icon: const Icon(Icons.add_rounded),
        label: const Text(AppStrings.nuevaUnidad),
      ),
      body: Column(
        children: [
          GradientHeader(
            title: widget.curso.nombre,
            subtitle: 'Ciclo ${widget.cicloNumero} · ${widget.curso.creditos} ${AppStrings.creditos}',
          ),
          Expanded(
            child: _loading
                ? const AppLoading()
                : _unidades.isEmpty
                    ? EmptyState(
                        icon: Icons.folder_open_rounded,
                        title: 'Sin unidades aún',
                        subtitle: 'Crea unidades para organizar tu material (Teoría, Lab, Parcial...)',
                        action: FilledButton.icon(
                          onPressed: _crearUnidad,
                          icon: const Icon(Icons.add),
                          label: const Text(AppStrings.nuevaUnidad),
                        ),
                      )
                    : ListView.builder(
                        padding: AppDecorations.pagePadding,
                        itemCount: _unidades.length,
                        itemBuilder: (context, index) {
                          final unidad = _unidades[index];
                          return AppListTile(
                            title: unidad.nombre,
                            subtitle: '${AppStrings.unidad} ${unidad.orden}',
                            leading: Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: Theme.of(context).colorScheme.primaryContainer,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(
                                child: Text(
                                  '${unidad.orden}',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Theme.of(context).colorScheme.primary,
                                  ),
                                ),
                              ),
                            ),
                            onTap: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => UnidadScreen(
                                    unidad: unidad,
                                    curso: widget.curso,
                                  ),
                                ),
                              );
                              await _load();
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
