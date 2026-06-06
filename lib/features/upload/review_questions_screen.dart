/// Revisión y selección de preguntas generadas antes de guardar.
library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/app_decorations.dart';
import '../../core/constants.dart';
import '../../core/strings.dart';
import '../../data/database/app_database.dart';
import '../../data/models/pregunta_generada.dart';
import '../../providers/app_providers.dart';
import '../../widgets/gradient_header.dart';

class ReviewQuestionsScreen extends ConsumerStatefulWidget {
  const ReviewQuestionsScreen({
    super.key,
    required this.material,
    required this.unidadId,
    required this.generadas,
  });

  final Materiale material;
  final int unidadId;
  final List<PreguntaGenerada> generadas;

  @override
  ConsumerState<ReviewQuestionsScreen> createState() => _ReviewQuestionsScreenState();
}

class _ReviewQuestionsScreenState extends ConsumerState<ReviewQuestionsScreen> {
  late List<bool> _selected;

  @override
  void initState() {
    super.initState();
    _selected = List.filled(widget.generadas.length, true);
  }

  int get _selectedCount => _selected.where((s) => s).length;

  int get _quizCount => widget.generadas.where((g) => !g.esFlashcard).length;

  int get _flashCount => widget.generadas.where((g) => g.esFlashcard).length;

  Future<void> _guardar() async {
    final toSave = <PreguntaGenerada>[];
    for (var i = 0; i < widget.generadas.length; i++) {
      if (_selected[i]) toSave.add(widget.generadas[i]);
    }

    await ref.read(materialRepositoryProvider).guardarPreguntasGeneradas(
          materialId: widget.material.id,
          unidadId: widget.unidadId,
          preguntas: toSave,
        );

    if (mounted) Navigator.pop(context, true);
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
            title: AppStrings.revisarPreguntas,
            subtitle:
                '$_selectedCount de ${widget.generadas.length} · Quiz: $_quizCount · Flashcards: $_flashCount',
          ),
          Expanded(
            child: ListView.builder(
              padding: AppDecorations.pagePadding,
              itemCount: widget.generadas.length,
              itemBuilder: (context, index) {
                final pg = widget.generadas[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () => setState(() => _selected[index] = !_selected[index]),
                      borderRadius: BorderRadius.circular(AppDecorations.radiusMd),
                      child: Ink(
                        decoration: AppDecorations.surfaceCard(context).copyWith(
                          border: _selected[index]
                              ? Border.all(
                                  color: Theme.of(context).colorScheme.primary,
                                  width: 2,
                                )
                              : null,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Checkbox(
                                value: _selected[index],
                                onChanged: (v) => setState(() => _selected[index] = v ?? false),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primaryContainer
                                            .withValues(alpha: 0.6),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        _tipoLabel(pg.tipo),
                                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                              fontWeight: FontWeight.w600,
                                              color: Theme.of(context).colorScheme.primary,
                                            ),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      pg.pregunta,
                                      style: Theme.of(context).textTheme.bodyLarge,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: FilledButton.icon(
                onPressed: _selectedCount > 0 ? _guardar : null,
                icon: const Icon(Icons.save_rounded),
                label: Text('${AppStrings.confirmarGuardar} ($_selectedCount)'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _tipoLabel(String tipo) {
    switch (tipo) {
      case TipoPregunta.flashcard:
        return 'Flashcard';
      case TipoPregunta.verdaderoFalso:
        return 'Verdadero / Falso';
      case TipoPregunta.completar:
        return 'Completar';
      case TipoPregunta.opcionMultiple:
        return 'Opción múltiple';
      default:
        return tipo;
    }
  }
}
