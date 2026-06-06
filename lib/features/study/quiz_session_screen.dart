/// Pantalla de **quiz / simulacro / repaso de errores**.
///
/// Flujo por pregunta:
/// 1. Usuario responde → **Verificar**
/// 2. Se muestra feedback (si falla: respuesta correcta + explicación)
/// 3. **Siguiente** → acumula [QuizAnswerRecord]
///
/// Al terminar navega a [QuizResultScreen] con retroalimentación de todas las respuestas.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/app_decorations.dart';
import '../../core/constants.dart';
import '../../core/strings.dart';
import '../../data/database/app_database.dart';
import '../../data/repositories/estudio_repository.dart';
import '../../providers/app_providers.dart';
import '../../widgets/app_loading.dart';
import '../../widgets/empty_state.dart';
import 'models/quiz_answer_record.dart';
import 'quiz_result_screen.dart';

class QuizSessionScreen extends ConsumerStatefulWidget {
  const QuizSessionScreen({
    super.key,
    required this.unidad,
    required this.modo,
    this.limite,
  });

  final Unidade unidad;
  final ModoEstudio modo;
  final int? limite;

  @override
  ConsumerState<QuizSessionScreen> createState() => _QuizSessionScreenState();
}

class _QuizSessionScreenState extends ConsumerState<QuizSessionScreen> {
  List<Pregunta> _preguntas = [];
  final List<QuizAnswerRecord> _records = [];
  int _index = 0;
  int _aciertos = 0;
  bool _loading = true;
  bool _mostrandoFeedback = false;
  String? _selectedOption;
  String? _ultimaRespuesta;
  bool _ultimoAcerto = false;
  final _textController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final preguntas = await ref.read(estudioRepositoryProvider).getPreguntasParaQuiz(
          widget.unidad.id,
          modo: widget.modo,
          limite: widget.limite,
        );
    if (mounted) {
      setState(() {
        _preguntas = preguntas;
        _loading = false;
      });
    }
  }

  bool _esCorrecta(Pregunta p, String respuesta) {
    return respuesta.trim().toLowerCase() == p.respuestaCorrecta.trim().toLowerCase();
  }

  String _formatearRespuesta(Pregunta p, String raw) {
    if (p.tipo == TipoPregunta.verdaderoFalso) {
      final r = raw.toLowerCase();
      return r == 'verdadero' ? AppStrings.verdadero : AppStrings.falso;
    }
    return raw;
  }

  Future<void> _registrarRespuesta(String respuesta) async {
    final p = _preguntas[_index];
    final acerto = _esCorrecta(p, respuesta);

    if (acerto) _aciertos++;

    await ref.read(estudioRepositoryProvider).registrarRespuestaPregunta(
          preguntaId: p.id,
          acerto: acerto,
          respuestaDada: respuesta,
        );

    _records.add(QuizAnswerRecord(
      pregunta: p,
      respuestaDada: respuesta,
      acerto: acerto,
    ));

    setState(() {
      _mostrandoFeedback = true;
      _ultimaRespuesta = respuesta;
      _ultimoAcerto = acerto;
    });
  }

  Future<void> _siguientePregunta() async {
    if (_index + 1 >= _preguntas.length) {
      final score = ((_aciertos / _preguntas.length) * 100).round();
      await ref.read(estudioRepositoryProvider).registrarLogroQuiz(score, widget.unidad.id);
      await ref.read(perfilRepositoryProvider).registrarSesionEstudio(10);

      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => QuizResultScreen(
            scorePercent: score,
            aciertos: _aciertos,
            total: _preguntas.length,
            records: List.from(_records),
          ),
        ),
      );
      return;
    }

    setState(() {
      _index++;
      _mostrandoFeedback = false;
      _selectedOption = null;
      _ultimaRespuesta = null;
      _textController.clear();
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  Widget _buildFeedbackCard(Pregunta p) {
    final scheme = Theme.of(context).colorScheme;
    final correcta = _formatearRespuesta(p, p.respuestaCorrecta);
    final dada = _ultimaRespuesta != null ? _formatearRespuesta(p, _ultimaRespuesta!) : '';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _ultimoAcerto
            ? Colors.green.withValues(alpha: 0.12)
            : Colors.red.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppDecorations.radiusMd),
        border: Border.all(
          color: _ultimoAcerto ? Colors.green.shade400 : Colors.red.shade300,
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                _ultimoAcerto ? Icons.check_circle_rounded : Icons.cancel_rounded,
                color: _ultimoAcerto ? Colors.green.shade700 : Colors.red.shade700,
              ),
              const SizedBox(width: 10),
              Text(
                _ultimoAcerto ? AppStrings.acertaste : AppStrings.fallaste,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: _ultimoAcerto ? Colors.green.shade800 : Colors.red.shade800,
                    ),
              ),
            ],
          ),
          if (!_ultimoAcerto) ...[
            const SizedBox(height: 14),
            Text(
              AppStrings.tuRespuesta,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              dada,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.red.shade800,
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 12),
            Text(
              AppStrings.respuestaCorrectaEs,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              correcta,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.green.shade800,
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ] else ...[
            const SizedBox(height: 8),
            Text(
              correcta,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.green.shade800,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ],
          if (p.explicacion != null && p.explicacion!.trim().isNotEmpty) ...[
            const SizedBox(height: 14),
            Divider(color: scheme.outlineVariant.withValues(alpha: 0.5)),
            const SizedBox(height: 8),
            Text(
              AppStrings.explicacionLabel,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: scheme.primary,
                  ),
            ),
            const SizedBox(height: 6),
            Text(
              p.explicacion!,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.4),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildInput(Pregunta p, List<String> opciones) {
    if (_mostrandoFeedback) {
      return Column(
        children: [
          Expanded(child: SingleChildScrollView(child: _buildFeedbackCard(p))),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _siguientePregunta,
            icon: Icon(
              _index + 1 >= _preguntas.length ? Icons.flag_rounded : Icons.arrow_forward_rounded,
            ),
            label: Text(
              _index + 1 >= _preguntas.length ? AppStrings.finalizar : AppStrings.siguiente,
            ),
          ),
        ],
      );
    }

    if (p.tipo == TipoPregunta.opcionMultiple && opciones.isNotEmpty) {
      return Column(
        children: [
          Expanded(
            child: ListView.separated(
              itemCount: opciones.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final op = opciones[i];
                final selected = _selectedOption == op;
                return Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => setState(() => _selectedOption = op),
                    borderRadius: BorderRadius.circular(14),
                    child: Ink(
                      decoration: BoxDecoration(
                        color: selected
                            ? Theme.of(context).colorScheme.primaryContainer
                            : Theme.of(context).colorScheme.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: selected
                              ? Theme.of(context).colorScheme.primary
                              : Theme.of(context).colorScheme.outlineVariant,
                          width: selected ? 2 : 1,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Icon(
                              selected ? Icons.radio_button_checked : Icons.radio_button_off,
                              color: selected
                                  ? Theme.of(context).colorScheme.primary
                                  : Theme.of(context).colorScheme.onSurfaceVariant,
                            ),
                            const SizedBox(width: 12),
                            Expanded(child: Text(op)),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: _selectedOption == null ? null : () => _registrarRespuesta(_selectedOption!),
            child: const Text(AppStrings.verificar),
          ),
        ],
      );
    }

    if (p.tipo == TipoPregunta.verdaderoFalso) {
      return Column(
        children: [
          const Spacer(),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => _registrarRespuesta('verdadero'),
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text(AppStrings.verdadero),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _registrarRespuesta('falso'),
                  icon: const Icon(Icons.cancel_outlined),
                  label: const Text(AppStrings.falso),
                ),
              ),
            ],
          ),
        ],
      );
    }

    return Column(
      children: [
        TextField(
          controller: _textController,
          onChanged: (_) => setState(() {}),
          decoration: const InputDecoration(
            labelText: AppStrings.escribeRespuesta,
            prefixIcon: Icon(Icons.edit_rounded),
          ),
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: _textController.text.trim().isEmpty
              ? null
              : () => _registrarRespuesta(_textController.text),
          child: const Text(AppStrings.verificar),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: AppLoading());
    }

    if (_preguntas.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text(AppStrings.modoQuiz)),
        body: const EmptyState(
          icon: Icons.quiz_rounded,
          title: AppStrings.sinPreguntas,
          subtitle: AppStrings.sinPreguntasQuizHint,
        ),
      );
    }

    final p = _preguntas[_index];
    final opciones = ref.read(estudioRepositoryProvider).parseOpciones(p);
    final progress = (_index + 1) / _preguntas.length;

    return Scaffold(
      appBar: AppBar(
        title: Text('Pregunta ${_index + 1} de ${_preguntas.length}'),
      ),
      body: Padding(
        padding: AppDecorations.pagePadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(value: progress, minHeight: 6),
            ),
            const SizedBox(height: 24),
            if (!_mostrandoFeedback)
              Container(
                padding: const EdgeInsets.all(20),
                decoration: AppDecorations.surfaceCard(context),
                child: Text(
                  p.pregunta,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        height: 1.35,
                      ),
                ),
              ),
            if (_mostrandoFeedback) ...[
              Text(
                p.pregunta,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      height: 1.3,
                    ),
              ),
              const SizedBox(height: 12),
            ] else
              const SizedBox(height: 20),
            Expanded(child: _buildInput(p, opciones)),
          ],
        ),
      ),
    );
  }
}
