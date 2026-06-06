/// Subida de material y generación de preguntas.
library;

import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/app_decorations.dart';
import '../../core/strings.dart';
import '../../core/supported_formats.dart';
import '../../data/database/app_database.dart';
import '../../providers/app_providers.dart';
import '../../widgets/gradient_header.dart';
import 'review_questions_screen.dart';

class UploadScreen extends ConsumerStatefulWidget {
  const UploadScreen({
    super.key,
    required this.unidad,
    required this.curso,
  });

  final Unidade unidad;
  final Curso curso;

  @override
  ConsumerState<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends ConsumerState<UploadScreen> {
  File? _file;
  final _tituloController = TextEditingController();
  final _textoManualController = TextEditingController();
  bool _processing = false;
  String? _processingDetail;

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: SupportedFormats.pickerExtensions,
    );
    if (result == null || result.files.single.path == null) return;
    setState(() {
      _file = File(result.files.single.path!);
      if (_tituloController.text.isEmpty) {
        _tituloController.text = result.files.single.name;
      }
    });
  }

  Future<void> _process() async {
    if (_file == null) return;
    setState(() {
      _processing = true;
      _processingDetail = _file!.path.toLowerCase().endsWith('.pdf')
          ? AppStrings.ocrProcesando
          : null;
    });

    try {
      final repo = ref.read(materialRepositoryProvider);
      final textoManual = _textoManualController.text.trim();
      final result = await repo.uploadAndGenerate(
        sourceFile: _file!,
        unidadId: widget.unidad.id,
        titulo: _tituloController.text.trim().isEmpty
            ? _file!.path.split(Platform.pathSeparator).last
            : _tituloController.text.trim(),
        textoManual: textoManual.isEmpty ? null : textoManual,
        onOcrPageProgress: (current, total) {
          if (mounted) {
            setState(() {
              _processingDetail = '${AppStrings.ocrPagina} $current/$total…';
            });
          }
        },
      );

      if (!mounted) return;

      if (result.generadas.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              result.calidadTexto < 0.55
                  ? AppStrings.pdfTextoBajoCalidad
                  : 'No se generaron preguntas. Prueba con más texto o otro formato.',
            ),
          ),
        );
        Navigator.pop(context);
        return;
      }

      if (result.calidadTexto < 0.55 && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(AppStrings.pdfTextoBajoCalidad)),
        );
      }

      final saved = await Navigator.push<bool>(
        context,
        MaterialPageRoute(
          builder: (_) => ReviewQuestionsScreen(
            material: result.material,
            unidadId: widget.unidad.id,
            generadas: result.generadas,
          ),
        ),
      );

      if (saved == true && mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString().replaceFirst('Exception: ', '')),
            duration: const Duration(seconds: 6),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _processing = false);
    }
  }

  @override
  void dispose() {
    _tituloController.dispose();
    _textoManualController.dispose();
    super.dispose();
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
      body: Column(
        children: [
          GradientHeader(
            title: AppStrings.subirMaterial,
            subtitle: '${widget.curso.nombre} · ${widget.unidad.nombre}',
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: AppDecorations.pagePadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  InkWell(
                    onTap: _pickFile,
                    borderRadius: BorderRadius.circular(AppDecorations.radiusMd),
                    child: Ink(
                      decoration: AppDecorations.surfaceCard(context),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
                        child: Column(
                          children: [
                            Icon(
                              Icons.cloud_upload_rounded,
                              size: 56,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              AppStrings.seleccionarArchivo,
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              SupportedFormats.displayLabel,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                                  ),
                            ),
                            if (_file != null) ...[
                              const SizedBox(height: 16),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).colorScheme.primaryContainer,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  _file!.path.split(Platform.pathSeparator).last,
                                  style: TextStyle(
                                    color: Theme.of(context).colorScheme.primary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: _tituloController,
                    decoration: const InputDecoration(
                      labelText: 'Título del material',
                      prefixIcon: Icon(Icons.title_rounded),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    AppStrings.pegarTextoMaterial,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    AppStrings.pegarTextoMaterialAyuda,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _textoManualController,
                    minLines: 5,
                    maxLines: 12,
                    decoration: const InputDecoration(
                      hintText: AppStrings.pegarTextoMaterialHint,
                      alignLabelWithHint: true,
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 32),
                  FilledButton.icon(
                    onPressed: _file == null || _processing ? null : _process,
                    icon: _processing
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                          )
                        : const Icon(Icons.auto_awesome_rounded),
                    label: Text(
                      _processing
                          ? (_processingDetail ?? AppStrings.procesando)
                          : AppStrings.generarPreguntas,
                    ),
                  ),
                  if (_processing && _processingDetail != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      'El PDF escaneado se procesa en el celular (sin internet). '
                      'Puede tardar 1–3 minutos.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
