/// Pantalla de selección de modo de estudio.
library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../config/mensajes_loader.dart';
import '../../core/app_decorations.dart';
import '../../core/constants.dart';
import '../../core/strings.dart';
import '../../data/database/app_database.dart';
import '../../data/repositories/estudio_repository.dart';
import '../../providers/app_providers.dart';
import '../../widgets/app_loading.dart';
import '../../widgets/gradient_header.dart';
import '../../widgets/study_mode_card.dart';
import 'flashcard_session_screen.dart';
import 'focus_timer_sheet.dart';
import 'quiz_session_screen.dart';
import 'srs_review_screen.dart';

class StudyScreen extends ConsumerStatefulWidget {
  const StudyScreen({super.key, required this.unidad});

  final Unidade unidad;

  @override
  ConsumerState<StudyScreen> createState() => _StudyScreenState();
}

class _StudyScreenState extends ConsumerState<StudyScreen> {
  int _flashcards = 0;
  int _preguntasQuiz = 0;
  int _preguntasFalladas = 0;
  int _repasosSrs = 0;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final material = ref.read(materialRepositoryProvider);
    final estudio = ref.read(estudioRepositoryProvider);

    final flashcards = await material.getFlashcardsByUnidad(widget.unidad.id);
    final preguntas = await material.getPreguntasByUnidad(widget.unidad.id);
    final quiz = preguntas.where((p) => p.tipo != TipoPregunta.flashcard).toList();
    final falladas = await estudio.getPreguntasParaQuiz(
      widget.unidad.id,
      modo: ModoEstudio.repasoErrores,
    );
    final srs = await estudio.countRepasosPendientes();

    if (mounted) {
      setState(() {
        _flashcards = flashcards.length;
        _preguntasQuiz = quiz.length;
        _preguntasFalladas = falladas.length;
        _repasosSrs = srs;
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: AppLoading());
    }

    final scheme = Theme.of(context).colorScheme;
    final quote = MensajesLoader.mensajeAntesQuiz();
    final modes = <Widget>[];

    if (_repasosSrs > 0) {
      modes.add(
        StudyModeCard(
          icon: Icons.auto_stories_rounded,
          title: AppStrings.repasoEspaciado,
          subtitle: '$_repasosSrs tarjetas pendientes · SM-2',
          color: Colors.indigo,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SrsReviewScreen()),
            );
          },
        ).animate().fadeIn(duration: 350.ms),
      );
    }

    if (_flashcards > 0) {
      modes.add(
        StudyModeCard(
          icon: Icons.style_rounded,
          title: AppStrings.modoFlashcards,
          subtitle: '$_flashcards tarjetas · memoriza conceptos clave',
          color: scheme.primary,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => FlashcardSessionScreen(unidad: widget.unidad),
              ),
            );
          },
        ).animate(delay: 50.ms).fadeIn().slideX(begin: 0.05, end: 0),
      );
    }

    if (_preguntasQuiz > 0) {
      modes.add(
        StudyModeCard(
          icon: Icons.quiz_rounded,
          title: AppStrings.modoQuiz,
          subtitle: '$_preguntasQuiz preguntas · practica variadas',
          color: Colors.teal,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => QuizSessionScreen(
                  unidad: widget.unidad,
                  modo: ModoEstudio.quiz,
                ),
              ),
            );
          },
        ).animate(delay: 100.ms).fadeIn().slideX(begin: 0.05, end: 0),
      );
    }

    if (_preguntasFalladas > 0) {
      modes.add(
        StudyModeCard(
          icon: Icons.error_outline_rounded,
          title: AppStrings.modoRepasoErrores,
          subtitle: '$_preguntasFalladas preguntas que fallaste',
          color: Colors.orange,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => QuizSessionScreen(
                  unidad: widget.unidad,
                  modo: ModoEstudio.repasoErrores,
                ),
              ),
            );
          },
        ).animate(delay: 150.ms).fadeIn().slideX(begin: 0.05, end: 0),
      );
    }

    if (_preguntasQuiz >= 5) {
      modes.add(
        StudyModeCard(
          icon: Icons.timer_rounded,
          title: AppStrings.modoSimulacro,
          subtitle: '30 preguntas · simula un examen',
          color: Colors.deepPurple,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => QuizSessionScreen(
                  unidad: widget.unidad,
                  modo: ModoEstudio.simulacro,
                  limite: 30,
                ),
              ),
            );
          },
        ).animate(delay: 200.ms).fadeIn().slideX(begin: 0.05, end: 0),
      );
    }

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        systemOverlayStyle: SystemUiOverlayStyle.light,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            tooltip: 'Pomodoro (25 min)',
            icon: const Icon(Icons.timer_outlined, color: Colors.white),
            onPressed: () => FocusTimerSheet.show(context),
          ),
        ],
      ),
      body: Column(
        children: [
          GradientHeader(
            title: AppStrings.estudiar,
            subtitle: quote,
          ),
          Expanded(
            child: modes.isEmpty
                ? Center(
                    child: Padding(
                      padding: AppDecorations.pagePadding,
                      child: Text(
                        AppStrings.sinPreguntas,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: Theme.of(context).colorScheme.onSurfaceVariant,
                            ),
                      ),
                    ),
                  )
                : ListView(
                    padding: AppDecorations.pagePadding,
                    children: [
                      for (var i = 0; i < modes.length; i++) ...[
                        if (i > 0) const SizedBox(height: 12),
                        modes[i],
                      ],
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
