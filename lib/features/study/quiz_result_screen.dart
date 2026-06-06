/// Resultado del quiz con confeti, mensaje motivacional y retroalimentación.
library;

import 'dart:math';

import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';

import '../../config/mensajes_loader.dart';
import '../../config/personalizacion.dart';
import '../../config/theme.dart';
import '../../core/app_decorations.dart';
import '../../core/constants.dart';
import '../../core/strings.dart';
import '../../data/database/app_database.dart';
import '../../providers/app_providers.dart';
import 'models/quiz_answer_record.dart';

class QuizResultScreen extends ConsumerStatefulWidget {
  const QuizResultScreen({
    super.key,
    required this.scorePercent,
    required this.aciertos,
    required this.total,
    this.records = const [],
  });

  final int scorePercent;
  final int aciertos;
  final int total;
  final List<QuizAnswerRecord> records;

  @override
  ConsumerState<QuizResultScreen> createState() => _QuizResultScreenState();
}

class _QuizResultScreenState extends ConsumerState<QuizResultScreen> {
  late ConfettiController _confettiController;
  bool _mostrarDetalle = false;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(
      duration: const Duration(seconds: 3),
    );
    if (widget.scorePercent >= kUmbralCelebracion) {
      _confettiController.play();
    }
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  String _formatearRespuesta(Pregunta p, String raw) {
    if (p.tipo == TipoPregunta.verdaderoFalso) {
      return raw.toLowerCase() == 'verdadero' ? AppStrings.verdadero : AppStrings.falso;
    }
    return raw;
  }

  Widget _buildRecordTile(QuizAnswerRecord r) {
    final p = r.pregunta;
    final scheme = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: AppDecorations.surfaceCard(context).copyWith(
        border: Border.all(
          color: r.acerto
              ? Colors.green.withValues(alpha: 0.4)
              : Colors.red.withValues(alpha: 0.35),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                r.acerto ? Icons.check_circle_rounded : Icons.cancel_rounded,
                color: r.acerto ? Colors.green.shade700 : Colors.red.shade700,
                size: 22,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  p.pregunta,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        height: 1.3,
                      ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (!r.acerto) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${AppStrings.tuRespuesta}: ',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Colors.red.shade700,
                      ),
                ),
                Expanded(
                  child: Text(
                    _formatearRespuesta(p, r.respuestaDada),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.red.shade800,
                        ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
          ],
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${AppStrings.respuestaCorrectaEs}: ',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Colors.green.shade800,
                    ),
              ),
              Expanded(
                child: Text(
                  _formatearRespuesta(p, p.respuestaCorrecta),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Colors.green.shade900,
                      ),
                ),
              ),
            ],
          ),
          if (p.explicacion != null && p.explicacion!.trim().isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              AppStrings.explicacionLabel,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: scheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              p.explicacion!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(height: 1.4),
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final perfilAsync = ref.watch(perfilRepositoryProvider).watchPerfil();
    final tieneRecords = widget.records.isNotEmpty;

    return StreamBuilder(
      stream: perfilAsync,
      builder: (context, snapshot) {
        final nombre = snapshot.data?.nombre ?? kNombreEstudiante;
        final mensaje = MensajesLoader.mensajePostQuiz(widget.scorePercent, nombre);
        final showCelebration = widget.scorePercent >= kUmbralCelebracion;
        final isPerfect = widget.scorePercent >= 100;

        if (_mostrarDetalle && tieneRecords) {
          return Scaffold(
            appBar: AppBar(
              title: const Text(AppStrings.retroalimentacion),
              leading: IconButton(
                icon: const Icon(Icons.arrow_back_rounded),
                onPressed: () => setState(() => _mostrarDetalle = false),
              ),
            ),
            body: ListView(
              padding: AppDecorations.pagePadding,
              children: [
                Text(
                  '${widget.aciertos}/${widget.total} ${AppStrings.aciertos}',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 16),
                ...widget.records.map(_buildRecordTile),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(AppStrings.volver),
                ),
              ],
            ),
          );
        }

        return Scaffold(
          body: Stack(
            alignment: Alignment.topCenter,
            children: [
              Container(
                decoration: BoxDecoration(
                  gradient: showCelebration
                      ? AppDecorations.primaryGradient(context)
                      : null,
                  color: showCelebration ? null : Theme.of(context).colorScheme.surface,
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: AppDecorations.pagePadding,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (showCelebration)
                        SizedBox(
                          height: 100,
                          child: Lottie.asset('assets/lottie/celebration.json'),
                        ),
                      Container(
                        width: 140,
                        height: 140,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: showCelebration
                              ? Colors.white.withValues(alpha: 0.2)
                              : Theme.of(context).colorScheme.primaryContainer,
                          border: Border.all(
                            color: showCelebration
                                ? Colors.white38
                                : Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
                            width: 4,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            '${widget.scorePercent}%',
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: showCelebration
                                      ? Colors.white
                                      : Theme.of(context).colorScheme.primary,
                                ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        '${widget.aciertos}/${widget.total} ${AppStrings.aciertos}',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: showCelebration
                                  ? Colors.white.withValues(alpha: 0.9)
                                  : Theme.of(context).colorScheme.onSurfaceVariant,
                            ),
                      ),
                      if (isPerfect) ...[
                        const SizedBox(height: 8),
                        Icon(Icons.stars_rounded, color: colorFromHex(kColorAcento), size: 32),
                      ],
                      const SizedBox(height: 24),
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: showCelebration
                              ? Colors.white.withValues(alpha: 0.15)
                              : AppDecorations.surfaceCard(context).color,
                          borderRadius: BorderRadius.circular(AppDecorations.radiusMd),
                          border: showCelebration ? Border.all(color: Colors.white24) : null,
                        ),
                        child: Text(
                          mensaje,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: showCelebration ? Colors.white : null,
                                height: 1.4,
                              ),
                        ),
                      ),
                      if (tieneRecords) ...[
                        const SizedBox(height: 20),
                        OutlinedButton.icon(
                          onPressed: () => setState(() => _mostrarDetalle = true),
                          style: showCelebration
                              ? OutlinedButton.styleFrom(foregroundColor: Colors.white)
                              : null,
                          icon: const Icon(Icons.fact_check_rounded),
                          label: const Text(AppStrings.verRetroalimentacion),
                        ),
                      ],
                      const SizedBox(height: 24),
                      FilledButton.icon(
                        onPressed: () => Navigator.pop(context),
                        style: showCelebration
                            ? FilledButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: colorFromHex(kColorPrimario),
                              )
                            : null,
                        icon: const Icon(Icons.home_rounded),
                        label: const Text(AppStrings.volver),
                      ),
                    ],
                  ),
                ),
              ),
              if (showCelebration)
                ConfettiWidget(
                  confettiController: _confettiController,
                  blastDirection: pi / 2,
                  maxBlastForce: 8,
                  minBlastForce: 4,
                  emissionFrequency: 0.04,
                  numberOfParticles: 24,
                  gravity: 0.12,
                  colors: [
                    Colors.white,
                    colorFromHex(kColorAcento),
                    colorFromHex(kColorPrimario),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }
}
