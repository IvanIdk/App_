/// Detalle de unidad: materiales, estudio y subida.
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
import '../../widgets/section_header.dart';
import '../../widgets/stat_card.dart';
import '../study/study_screen.dart';
import '../upload/import_html_flashcards_screen.dart';
import '../upload/upload_screen.dart';

class UnidadScreen extends ConsumerStatefulWidget {
  const UnidadScreen({
    super.key,
    required this.unidad,
    required this.curso,
  });

  final Unidade unidad;
  final Curso curso;

  @override
  ConsumerState<UnidadScreen> createState() => _UnidadScreenState();
}

class _UnidadScreenState extends ConsumerState<UnidadScreen> {
  List<Materiale> _materiales = [];
  int _preguntasCount = 0;
  int _flashcardsCount = 0;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final repo = ref.read(materialRepositoryProvider);
    final materiales = await repo.getMaterialesByUnidad(widget.unidad.id);
    final preguntas = await repo.getPreguntasByUnidad(widget.unidad.id);
    final flashcards = await repo.getFlashcardsByUnidad(widget.unidad.id);
    if (mounted) {
      setState(() {
        _materiales = materiales;
        _preguntasCount = preguntas.length;
        _flashcardsCount = flashcards.length;
        _loading = false;
      });
    }
  }

  Future<void> _openUpload() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => UploadScreen(unidad: widget.unidad, curso: widget.curso),
      ),
    );
    await _load();
  }

  Future<void> _openImportHtml() async {
    final ok = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => ImportHtmlFlashcardsScreen(
          unidad: widget.unidad,
          curso: widget.curso,
        ),
      ),
    );
    if (ok == true) await _load();
  }

  Future<void> _confirmDeleteMaterial(Materiale material) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text(AppStrings.eliminarMaterial),
        content: Text(
          '${AppStrings.confirmarEliminarMaterial}\n\n"${material.titulo}"',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text(AppStrings.cancelar),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
            ),
            child: const Text(AppStrings.eliminar),
          ),
        ],
      ),
    );

    if (ok != true || !mounted) return;

    try {
      await ref.read(materialRepositoryProvider).deleteMaterial(material.id);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.materialEliminado)),
      );
      await _load();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${AppStrings.errorEliminarMaterial}: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final canStudy = _preguntasCount > 0 || _flashcardsCount > 0;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        systemOverlayStyle: SystemUiOverlayStyle.light,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          FloatingActionButton.extended(
            heroTag: 'import_html',
            onPressed: _openImportHtml,
            icon: const Icon(Icons.code_rounded),
            label: const Text(AppStrings.importarHtml),
          ),
          const SizedBox(height: 12),
          FloatingActionButton.extended(
            heroTag: 'upload_file',
            onPressed: _openUpload,
            icon: const Icon(Icons.upload_file_rounded),
            label: const Text(AppStrings.subirMaterial),
          ),
        ],
      ),
      body: _loading
          ? const AppLoading()
          : Column(
              children: [
                GradientHeader(
                  title: widget.unidad.nombre,
                  subtitle: widget.curso.nombre,
                  bottom: Row(
                    children: [
                      StatCard(
                        icon: Icons.quiz_rounded,
                        label: AppStrings.preguntas,
                        value: '$_preguntasCount',
                      ),
                      const SizedBox(width: 12),
                      StatCard(
                        icon: Icons.style_rounded,
                        label: AppStrings.flashcards,
                        value: '$_flashcardsCount',
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: AppDecorations.pagePadding,
                    children: [
                      if (canStudy)
                        FilledButton.icon(
                          onPressed: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => StudyScreen(unidad: widget.unidad),
                              ),
                            );
                            await _load();
                          },
                          icon: const Icon(Icons.play_arrow_rounded),
                          label: const Text(AppStrings.estudiar),
                        ),
                      if (canStudy) const SizedBox(height: 24),
                      SectionHeader(title: AppStrings.materiales),
                      if (_materiales.isEmpty)
                        EmptyState(
                          icon: Icons.upload_file_rounded,
                          title: AppStrings.sinMateriales,
                          subtitle: 'Sube PDF, Word o TXT para generar preguntas automáticamente',
                          action: OutlinedButton.icon(
                            onPressed: _openUpload,
                            icon: const Icon(Icons.add),
                            label: const Text(AppStrings.subirMaterial),
                          ),
                        )
                      else
                        ..._materiales.map(
                          (m) => _MaterialTile(
                            material: m,
                            onDelete: () => _confirmDeleteMaterial(m),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

class _MaterialTile extends StatelessWidget {
  const _MaterialTile({
    required this.material,
    required this.onDelete,
  });

  final Materiale material;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (material.tipo) {
      'pdf' => (Icons.picture_as_pdf_rounded, Colors.red.shade400),
      'docx' => (Icons.description_rounded, Colors.blue.shade400),
      'html' => (Icons.code_rounded, Colors.deepPurple.shade400),
      _ => (Icons.insert_drive_file_rounded, Colors.grey),
    };

    return AppListTile(
      title: material.titulo,
      subtitle: material.tipo.toUpperCase(),
      leading: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: color),
      ),
      trailing: IconButton(
        icon: Icon(
          Icons.delete_outline_rounded,
          color: Theme.of(context).colorScheme.error,
        ),
        tooltip: AppStrings.eliminarMaterial,
        onPressed: onDelete,
      ),
      onTap: null,
    );
  }
}
