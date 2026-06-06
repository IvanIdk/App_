/// Sesión global de repasos SRS pendientes (SM-2).
library;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../config/flashcard_study_theme.dart';
import '../../core/app_decorations.dart';
import '../../core/strings.dart';
import '../../data/models/dashboard_stats.dart';
import '../../providers/app_providers.dart';
import '../../widgets/app_loading.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/gradient_header.dart';

class SrsReviewScreen extends ConsumerStatefulWidget {
  const SrsReviewScreen({super.key});

  @override
  ConsumerState<SrsReviewScreen> createState() => _SrsReviewScreenState();
}

class _SrsReviewScreenState extends ConsumerState<SrsReviewScreen> {
  List<SrsRepasoItem> _items = [];
  int _index = 0;
  bool _revealed = false;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final items = await ref.read(analyticsRepositoryProvider).getSrsRepasoItems();
    if (mounted) {
      setState(() {
        _items = items;
        _loading = false;
      });
    }
  }

  Future<void> _answer(bool acerto) async {
    if (_items.isEmpty) return;
    final item = _items[_index];
    final estudio = ref.read(estudioRepositoryProvider);

    if (item.isFlashcard) {
      await estudio.registrarRespuestaFlashcard(
        flashcardId: item.itemId,
        acerto: acerto,
      );
    } else {
      await estudio.registrarRespuestaPregunta(
        preguntaId: item.itemId,
        acerto: acerto,
      );
    }
    await ref.read(perfilRepositoryProvider).registrarSesionEstudio(1);

    if (_index + 1 >= _items.length) {
      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('¡Repaso SRS completado!')),
        );
      }
      return;
    }

    setState(() {
      _index++;
      _revealed = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: AppLoading());
    }

    if (_items.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text(AppStrings.repasoEspaciado)),
        body: const EmptyState(
          icon: Icons.check_circle_outline_rounded,
          title: AppStrings.sinRepasos,
        ),
      );
    }

    final item = _items[_index];
    final fc = FlashcardStudyTheme.of(context);
    final progress = (_index + 1) / _items.length;

    return Scaffold(
      backgroundColor: fc.sessionBackground,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text('${AppStrings.repasoEspaciado} ${_index + 1}/${_items.length}'),
      ),
      body: Column(
        children: [
          GradientHeader(
            title: AppStrings.repasoEspaciado,
            subtitle: 'Repaso espaciado SM-2 · memoria a largo plazo',
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 6,
                backgroundColor: fc.progressTrack,
                color: fc.progressFill,
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: AppDecorations.pagePadding,
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _revealed = true),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [fc.frontGradientStart, fc.frontGradientEnd],
                          ),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: fc.frontBorder),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.15),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              item.isFlashcard ? Icons.style_rounded : Icons.quiz_rounded,
                              size: 36,
                              color: fc.frontTitle,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              item.titulo,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: fc.frontTitle,
                                height: 1.3,
                              ),
                            ),
                            if (_revealed) ...[
                              const SizedBox(height: 20),
                              Divider(color: fc.divider),
                              const SizedBox(height: 12),
                              Text(
                                item.respuesta,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 15,
                                  height: 1.45,
                                  color: fc.bodyText,
                                ),
                              ),
                            ] else
                              Padding(
                                padding: const EdgeInsets.only(top: 16),
                                child: Text(
                                  'Toca para ver la respuesta',
                                  style: TextStyle(color: fc.frontHint, fontSize: 13),
                                ),
                              ),
                          ],
                        ),
                      ).animate(key: ValueKey(_index)).fadeIn(duration: 280.ms),
                    ),
                  ),
                  const SizedBox(height: 20),
                  if (_revealed)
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
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
