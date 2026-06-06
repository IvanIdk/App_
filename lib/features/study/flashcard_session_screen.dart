/// Sesión de flashcards con volteo 3D y registro SRS.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../config/flashcard_study_theme.dart';
import '../../core/app_decorations.dart';
import '../../core/strings.dart';
import '../../data/database/app_database.dart';
import '../../providers/app_providers.dart';
import '../../widgets/app_loading.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/flashcard_flip_widget.dart';
import 'models/flashcard_view_data.dart';

class FlashcardSessionScreen extends ConsumerStatefulWidget {
  const FlashcardSessionScreen({super.key, required this.unidad});

  final Unidade unidad;

  @override
  ConsumerState<FlashcardSessionScreen> createState() => _FlashcardSessionScreenState();
}

class _FlashcardSessionScreenState extends ConsumerState<FlashcardSessionScreen> {
  List<Flashcard> _cards = [];
  int _index = 0;
  bool _showAnswer = false;
  bool _loading = true;
  final GlobalKey<FlashcardFlipWidgetState> _flipKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final cards = await ref.read(estudioRepositoryProvider).getFlashcards(widget.unidad.id);
    if (mounted) {
      setState(() {
        _cards = cards;
        _loading = false;
      });
    }
  }

  Future<void> _answer(bool acerto) async {
    if (_cards.isEmpty) return;
    final card = _cards[_index];
    await ref.read(estudioRepositoryProvider).registrarRespuestaFlashcard(
          flashcardId: card.id,
          acerto: acerto,
        );
    await ref.read(perfilRepositoryProvider).registrarSesionEstudio(2);

    if (_index + 1 >= _cards.length) {
      if (mounted) Navigator.pop(context);
      return;
    }

    setState(() {
      _index++;
      _showAnswer = false;
    });
    _flipKey.currentState?.showFront();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: AppLoading());
    }

    if (_cards.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text(AppStrings.modoFlashcards)),
        body: const EmptyState(
          icon: Icons.style_rounded,
          title: AppStrings.sinPreguntas,
        ),
      );
    }

    final card = _cards[_index];
    final viewData = FlashcardViewData.fromFlashcard(card);
    final progress = (_index + 1) / _cards.length;
    final fc = FlashcardStudyTheme.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: fc.sessionBackground,
      appBar: AppBar(
        title: Text('Flashcards ${_index + 1}/${_cards.length}'),
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            tooltip: isDark ? 'Modo claro' : 'Modo oscuro',
            icon: Icon(isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded),
            onPressed: () async {
              await ref.read(perfilRepositoryProvider).toggleTemaOscuro(!isDark);
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    isDark ? 'Modo claro activado' : 'Modo oscuro activado (mejor de noche)',
                  ),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: AppDecorations.pagePadding,
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 6,
                backgroundColor: fc.progressTrack,
                color: fc.progressFill,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '🔄 Toca la tarjeta para voltear',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: fc.sessionHint,
                    fontWeight: FontWeight.w500,
                  ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: FlashcardFlipWidget(
                key: _flipKey,
                data: viewData,
                onFlip: (isBack) => setState(() => _showAnswer = isBack),
              ),
            ),
            const SizedBox(height: 16),
            if (_showAnswer) ...[
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _answer(false),
                      icon: const Icon(Icons.close_rounded),
                      label: const Text(AppStrings.fallo),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () => _answer(true),
                      icon: const Icon(Icons.check_rounded),
                      label: const Text(AppStrings.acierto),
                    ),
                  ),
                ],
              ),
            ] else
              Text(
                'Primero lee la pregunta y voltea la tarjeta',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
          ],
        ),
      ),
    );
  }
}
