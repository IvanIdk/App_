/// Pantalla principal con saludo, dashboard rápido y accesos.
library;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../config/mensajes_loader.dart';
import '../../config/personalizacion.dart';
import '../../config/theme.dart';
import '../../core/app_decorations.dart';
import '../../core/strings.dart';
import '../../data/models/dashboard_stats.dart';
import '../../providers/app_providers.dart';
import '../../widgets/animated_entry.dart';
import '../../widgets/app_list_tile.dart';
import '../../widgets/dashboard/motivation_quote_card.dart';
import '../../widgets/gradient_header.dart';
import '../../widgets/stat_card.dart';
import '../ciclos/ciclos_screen.dart';
import '../ciclos/curso_list_screen.dart';
import '../progress/progress_screen.dart';
import '../settings/settings_screen.dart';
import '../study/srs_review_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const _HomeTab(),
      const CiclosScreen(embedded: true),
      const ProgressScreen(embedded: true),
      const SettingsScreen(embedded: true),
    ];

    return Scaffold(
      body: pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: AppStrings.inicio,
          ),
          NavigationDestination(
            icon: Icon(Icons.school_outlined),
            selectedIcon: Icon(Icons.school_rounded),
            label: AppStrings.ciclos,
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights_rounded),
            label: AppStrings.progreso,
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings_rounded),
            label: AppStrings.ajustes,
          ),
        ],
      ).animate().fadeIn(duration: 300.ms),
    );
  }
}

class _HomeTab extends ConsumerStatefulWidget {
  const _HomeTab();

  @override
  ConsumerState<_HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends ConsumerState<_HomeTab> {
  DashboardStats? _stats;

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    final stats = await ref.read(analyticsRepositoryProvider).getDashboardStats();
    if (mounted) setState(() => _stats = stats);
  }

  @override
  Widget build(BuildContext context) {
    final perfilAsync = ref.watch(perfilRepositoryProvider).watchPerfil();

    return StreamBuilder(
      stream: perfilAsync,
      builder: (context, snapshot) {
        final perfil = snapshot.data;
        final nombre = perfil?.nombre ?? kNombreEstudiante;
        final ciclo = perfil?.cicloActual ?? kCicloActual;
        final mensaje = MensajesLoader.mensajeBienvenida(nombre);
        final meta = perfil?.metaDiariaMinutos ?? kMetaDiariaMinutos;
        final minutos = perfil?.minutosHoy ?? 0;
        final progress = (minutos / meta).clamp(0.0, 1.0);
        final repasos = _stats?.repasosPendientes ?? 0;
        final precision = _stats?.precisionGlobal ?? 0;

        return Column(
          children: [
            GradientHeader(
              title: '${AppStrings.hola}, $nombre',
              subtitle: mensaje,
              bottom: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.white24),
                ),
                child: Row(
                  children: [
                    Icon(
                      repasos > 0 ? Icons.notifications_active_rounded : Icons.check_circle_outline,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        repasos > 0
                            ? '$repasos ${AppStrings.repasosPendientes}'
                            : AppStrings.sinRepasos,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: _loadStats,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: AppDecorations.pagePadding,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AnimatedEntry(
                        index: 0,
                        child: MotivationQuoteCard(
                          message: MensajesLoader.mensajePersonalizado(),
                          nombre: nombre,
                        ),
                      ),
                      const SizedBox(height: 16),
                      AnimatedEntry(
                        index: 1,
                        child: Row(
                          children: [
                            StatCard(
                              icon: Icons.schedule_rounded,
                              label: AppStrings.minutosEstudiados,
                              value: '$minutos',
                            ),
                            const SizedBox(width: 12),
                            StatCard(
                              icon: Icons.percent_rounded,
                              label: AppStrings.precisionGlobal,
                              value: '$precision%',
                              color: Colors.teal,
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
                              icon: Icons.flag_rounded,
                              label: 'Meta diaria',
                              value: '$meta min',
                              color: colorFromHex(kColorAcento),
                            ),
                            const SizedBox(width: 12),
                            StatCard(
                              icon: Icons.local_fire_department_rounded,
                              label: AppStrings.racha,
                              value: '${_stats?.rachaDias ?? perfil?.rachaDias ?? 0}',
                              color: Colors.orange,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      AnimatedEntry(
                        index: 3,
                        child: Container(
                          padding: const EdgeInsets.all(18),
                          decoration: AppDecorations.surfaceCard(context),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Progreso de hoy',
                                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                          fontWeight: FontWeight.w600,
                                        ),
                                  ),
                                  Text(
                                    '${(progress * 100).round()}%',
                                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                          color: Theme.of(context).colorScheme.primary,
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: LinearProgressIndicator(
                                  value: progress,
                                  minHeight: 10,
                                  backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (repasos > 0) ...[
                        const SizedBox(height: 16),
                        AnimatedEntry(
                          index: 4,
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => const SrsReviewScreen()),
                                ).then((_) => _loadStats());
                              },
                              borderRadius: BorderRadius.circular(AppDecorations.radiusMd),
                              child: Ink(
                                decoration: BoxDecoration(
                                  gradient: AppDecorations.primaryGradient(context),
                                  borderRadius: BorderRadius.circular(AppDecorations.radiusMd),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(20),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.auto_stories_rounded, color: Colors.white, size: 32),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              AppStrings.iniciarRepaso,
                                              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                            ),
                                            Text(
                                              '$repasos tarjetas · repaso espaciado SM-2',
                                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                                    color: Colors.white70,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const Icon(Icons.arrow_forward_rounded, color: Colors.white),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 20),
                      Text(
                        'Acceso rápido',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      const SizedBox(height: 12),
                      AnimatedEntry(
                        index: 5,
                        child: AppListTile(
                          highlighted: true,
                          title: '${AppStrings.miCicloActual} $ciclo',
                          subtitle: '$kUniversidad · $kCarrera',
                          leading: Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              gradient: AppDecorations.primaryGradient(context),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Center(
                              child: Text(
                                ciclo,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                          onTap: () async {
                            final repo = ref.read(cicloRepositoryProvider);
                            final data = await repo.getCicloActualConCursos(ciclo);
                            if (!context.mounted || data == null) return;
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => CursoListScreen(
                                  ciclo: data.ciclo,
                                  cursos: data.cursos,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 10),
                      AnimatedEntry(
                        index: 6,
                        child: AppListTile(
                          title: AppStrings.dashboard,
                          subtitle: 'Gráficos, logros y debilidades',
                          leading: Icon(
                            Icons.insights_rounded,
                            color: Theme.of(context).colorScheme.primary,
                            size: 32,
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const ProgressScreen()),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
