/// Panel de progreso: estadísticas, gráficos, logros y debilidades.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../config/mensajes_loader.dart';
import '../../core/app_decorations.dart';
import '../../core/strings.dart';
import '../../data/database/app_database.dart';
import '../../data/models/dashboard_stats.dart';
import '../../providers/app_providers.dart';
import '../../widgets/animated_entry.dart';
import '../../widgets/app_list_tile.dart';
import '../../widgets/app_loading.dart';
import '../../widgets/dashboard/accuracy_trend_chart.dart';
import '../../widgets/dashboard/achievement_chip.dart';
import '../../widgets/dashboard/motivation_quote_card.dart';
import '../../widgets/dashboard/study_activity_chart.dart';
import '../../widgets/gradient_header.dart';
import '../../widgets/stat_card.dart';
import '../ciclos/ciclos_screen.dart';

class ProgressScreen extends ConsumerStatefulWidget {
  const ProgressScreen({super.key, this.embedded = false});

  final bool embedded;

  @override
  ConsumerState<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends ConsumerState<ProgressScreen> {
  DashboardStats? _stats;
  Map<String, int> _debilidades = {};
  List<Logro> _logros = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final analytics = ref.read(analyticsRepositoryProvider);
    final stats = await analytics.getDashboardStats();
    final debilidades = await ref.read(estudioRepositoryProvider).getDebilidades();
    final logros = await analytics.getLogrosRecientes();

    if (mounted) {
      setState(() {
        _stats = stats;
        _debilidades = debilidades;
        _logros = logros;
        _loading = false;
      });

      final msgRacha = MensajesLoader.mensajeRacha(stats.rachaDias);
      if (msgRacha != null && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(msgRacha), behavior: SnackBarBehavior.floating),
        );
      }
    }
  }

  void _reforzarConcepto(String concepto) async {
    final preguntas = await ref.read(estudioRepositoryProvider).getPreguntasPorConcepto(concepto);
    if (!mounted) return;
    if (preguntas.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No hay preguntas activas para "$concepto". Sube material primero.')),
      );
      return;
    }
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text(AppStrings.reforzarTema),
        content: Text(
          'Tienes ${preguntas.length} preguntas sobre este tema. '
          'Abre la unidad correspondiente en Ciclos y usa Repaso de errores o Quiz.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text(AppStrings.cancelar)),
          FilledButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CiclosScreen()),
              );
            },
            child: const Text(AppStrings.verCiclos),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_loading || _stats == null) {
      return const Scaffold(body: AppLoading());
    }

    final stats = _stats!;
    final sorted = _debilidades.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    final scroll = RefreshIndicator(
      onRefresh: _load,
      child: ListView(
        padding: AppDecorations.pagePadding,
        children: [
          AnimatedEntry(
            index: 0,
            child: MotivationQuoteCard(
              message: MensajesLoader.mensajePersonalizado(),
            ),
          ),
          const SizedBox(height: 16),
          AnimatedEntry(
            index: 1,
            child: Row(
              children: [
                StatCard(
                  icon: Icons.percent_rounded,
                  label: AppStrings.precisionGlobal,
                  value: '${stats.precisionGlobal}%',
                  color: Colors.teal,
                ),
                const SizedBox(width: 12),
                StatCard(
                  icon: Icons.local_fire_department_rounded,
                  label: AppStrings.racha,
                  value: '${stats.rachaDias}',
                  color: Colors.orange,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          AnimatedEntry(
            index: 2,
            child: Row(
              children: [
                StatCard(
                  icon: Icons.quiz_rounded,
                  label: AppStrings.preguntasActivas,
                  value: '${stats.totalPreguntas}',
                ),
                const SizedBox(width: 12),
                StatCard(
                  icon: Icons.style_rounded,
                  label: AppStrings.flashcards,
                  value: '${stats.totalFlashcards}',
                  color: Colors.indigo,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          AnimatedEntry(
            index: 3,
            child: StudyActivityChart(values: stats.actividadSemanal),
          ),
          const SizedBox(height: 16),
          AnimatedEntry(
            index: 4,
            child: AccuracyTrendChart(values: stats.precisionSemanal),
          ),
          const SizedBox(height: 24),
          Text(
            AppStrings.logrosRecientes,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          AnimatedEntry(
            index: 5,
            child: _logros.isEmpty
                ? Text(
                    AppStrings.sinLogros,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  )
                : SizedBox(
                    height: 72,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: _logros.map((l) => AchievementChip(tipo: l.tipo, fecha: l.fecha)).toList(),
                    ),
                  ),
          ),
          const SizedBox(height: 24),
          Text(
            'Áreas a reforzar',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          if (sorted.isEmpty)
            AnimatedEntry(
              index: 6,
              child: Text(
                AppStrings.sinDebilidades,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            )
          else
            ...sorted.asMap().entries.map(
              (e) => AnimatedEntry(
                index: 7 + e.key,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: AppListTile(
                    title: _labelConcepto(e.value.key),
                    subtitle: '${e.value.value}% de respuestas incorrectas',
                    leading: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.red.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.priority_high_rounded, color: Colors.red),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 16,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    onTap: () => _reforzarConcepto(e.value.key),
                  ),
                ),
              ),
            ),
          const SizedBox(height: 32),
        ],
      ),
    );

    if (widget.embedded) {
      return Column(
        children: [
          GradientHeader(
            title: AppStrings.dashboard,
            subtitle: AppStrings.dashboardSubtitle,
            bottom: Row(
              children: [
                StatCard(
                  icon: Icons.analytics_rounded,
                  label: 'Intentos totales',
                  value: '${stats.totalIntentos}',
                ),
                const SizedBox(width: 12),
                StatCard(
                  icon: Icons.folder_rounded,
                  label: AppStrings.materiales,
                  value: '${stats.totalMateriales}',
                  color: Colors.deepPurple,
                ),
              ],
            ),
          ),
          Expanded(child: scroll),
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.dashboard)),
      body: scroll,
    );
  }

  String _labelConcepto(String key) {
    switch (key) {
      case 'farmacia_dosis':
        return 'Farmacología / Dosis';
      case 'signos_vitales':
        return 'Signos vitales';
      case 'vias_administracion':
        return 'Vías de administración';
      case 'clave_roja':
        return 'Clave roja INMP';
      case 'clave_azul':
        return 'Clave azul INMP';
      case 'clave_amarilla':
        return 'Clave amarilla INMP';
      default:
        return key.replaceAll('_', ' ');
    }
  }
}
