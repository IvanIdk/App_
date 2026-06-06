/// Importar flashcards pegando HTML (p. ej. desde DeepSeek).
library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/app_decorations.dart';
import '../../core/strings.dart';
import '../../data/database/app_database.dart';
import '../../providers/app_providers.dart';
import '../../services/flashcard_import/deepseek_flashcard_prompt.dart';
import '../../services/flashcard_import/html_study_import_parser.dart';
import '../../widgets/gradient_header.dart';
import 'review_questions_screen.dart';

class ImportHtmlFlashcardsScreen extends ConsumerStatefulWidget {
  const ImportHtmlFlashcardsScreen({
    super.key,
    required this.unidad,
    required this.curso,
  });

  final Unidade unidad;
  final Curso curso;

  @override
  ConsumerState<ImportHtmlFlashcardsScreen> createState() =>
      _ImportHtmlFlashcardsScreenState();
}

class _ImportHtmlFlashcardsScreenState extends ConsumerState<ImportHtmlFlashcardsScreen> {
  final _tituloController = TextEditingController();
  final _htmlController = TextEditingController();
  bool _processing = false;
  int? _previewCount;

  @override
  void dispose() {
    _tituloController.dispose();
    _htmlController.dispose();
    super.dispose();
  }

  HtmlImportPreview? _previewData;

  void _preview() {
    final data = HtmlStudyImportParser.preview(_htmlController.text);
    setState(() {
      _previewData = data;
      _previewCount = data.total;
    });
    if (data.total == 0 && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.htmlSinContenido)),
      );
    }
  }

  Future<void> _importar() async {
    final html = _htmlController.text.trim();
    if (html.isEmpty) return;

    setState(() => _processing = true);

    try {
      final repo = ref.read(materialRepositoryProvider);
      final result = await repo.prepareHtmlStudyImport(
        unidadId: widget.unidad.id,
        titulo: _tituloController.text.trim().isEmpty
            ? 'Flashcards IA · ${widget.unidad.nombre}'
            : _tituloController.text.trim(),
        html: html,
      );

      if (!mounted) return;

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

      if (saved == true && mounted) Navigator.pop(context, true);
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

  void _copiarPrompt() {
    final tema = _tituloController.text.trim().isEmpty
        ? widget.unidad.nombre
        : _tituloController.text.trim();
    Clipboard.setData(ClipboardData(text: DeepseekFlashcardPrompt.plantilla(tema: tema)));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text(AppStrings.promptCopiado)),
    );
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
            title: AppStrings.importarHtml,
            subtitle: AppStrings.importarHtmlAyudaQuiz,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: AppDecorations.pagePadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ExpansionTile(
                    initiallyExpanded: true,
                    title: Text(
                      AppStrings.promptDeepSeek,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    subtitle: const Text(AppStrings.promptDeepSeekAyuda),
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          DeepseekFlashcardPrompt.plantilla(
                            tema: widget.unidad.nombre,
                          ),
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                fontFamily: 'monospace',
                                height: 1.35,
                              ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      OutlinedButton.icon(
                        onPressed: _copiarPrompt,
                        icon: const Icon(Icons.copy_rounded),
                        label: const Text(AppStrings.copiarPrompt),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _tituloController,
                    decoration: const InputDecoration(
                      labelText: 'Título del material',
                      prefixIcon: Icon(Icons.title_rounded),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _htmlController,
                    minLines: 12,
                    maxLines: 22,
                    onChanged: (_) => setState(() => _previewCount = null),
                    decoration: const InputDecoration(
                      labelText: AppStrings.pegarHtml,
                      hintText: AppStrings.pegarHtmlHint,
                      alignLabelWithHint: true,
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: _htmlController.text.trim().isEmpty ? null : _preview,
                    icon: const Icon(Icons.preview_rounded),
                    label: Text(
                      _previewData != null
                          ? 'Detectado: ${_previewData!.flashcards} flashcards · '
                              '${_previewData!.quiz} preguntas quiz/simulacro'
                          : AppStrings.vistaPreviaHtml,
                    ),
                  ),
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: _processing || _htmlController.text.trim().isEmpty
                        ? null
                        : _importar,
                    icon: _processing
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.download_done_rounded),
                    label: Text(
                      _processing ? AppStrings.procesando : AppStrings.importarTarjetas,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
