/// Ajustes: ciclo, meta, backup, disclaimer y tema.
library;

import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../config/personalizacion.dart';
import '../../core/app_decorations.dart';
import '../../core/strings.dart';
import '../../providers/app_providers.dart';
import '../../widgets/gradient_header.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key, this.embedded = false});

  final bool embedded;

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  String _cicloActual = kCicloActual;
  int _metaDiaria = kMetaDiariaMinutos;
  bool _temaOscuro = false;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final perfil = await ref.read(perfilRepositoryProvider).getPerfil();
    if (mounted) {
      setState(() {
        _cicloActual = perfil?.cicloActual ?? kCicloActual;
        _metaDiaria = perfil?.metaDiariaMinutos ?? kMetaDiariaMinutos;
        _temaOscuro = perfil?.temaOscuro ?? false;
        _loading = false;
      });
    }
  }

  Future<void> _exportBackup() async {
    try {
      final file = await ref.read(backupRepositoryProvider).exportBackup();
      await Share.shareXFiles([XFile(file.path)], text: 'Backup Estudios Enfermeria');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(AppStrings.backupExportado)),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${AppStrings.errorBackup}: $e')),
        );
      }
    }
  }

  Future<void> _importBackup() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );
    if (result == null || result.files.single.path == null) return;

    try {
      await ref.read(backupRepositoryProvider).importBackup(File(result.files.single.path!));
      await _load();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(AppStrings.backupImportado)),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${AppStrings.errorBackup}: $e')),
        );
      }
    }
  }

  Widget _settingsTile({
    required IconData icon,
    required String title,
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
    Color? iconColor,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppDecorations.radiusMd),
          child: Ink(
            decoration: AppDecorations.surfaceCard(context),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: (iconColor ?? Theme.of(context).colorScheme.primary)
                          .withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      icon,
                      color: iconColor ?? Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            )),
                        if (subtitle != null)
                          Text(
                            subtitle,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                                ),
                          ),
                      ],
                    ),
                  ),
                  if (trailing != null) trailing,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final content = ListView(
      padding: AppDecorations.pagePadding,
      children: [
        _settingsTile(
          icon: Icons.school_rounded,
          title: '$kUniversidad',
          subtitle: kCarrera,
          iconColor: Theme.of(context).colorScheme.primary,
        ),
        _settingsTile(
          icon: Icons.calendar_month_rounded,
          title: AppStrings.cambiarCiclo,
          subtitle: 'Ciclo $_cicloActual',
          trailing: DropdownButton<String>(
            value: _cicloActual,
            underline: const SizedBox.shrink(),
            items: List.generate(10, (i) {
              final n = (i + 1).toString().padLeft(2, '0');
              return DropdownMenuItem(value: n, child: Text(n));
            }),
            onChanged: (v) async {
              if (v == null) return;
              await ref.read(perfilRepositoryProvider).updateCicloActual(v);
              setState(() => _cicloActual = v);
            },
          ),
        ),
        _settingsTile(
          icon: Icons.timer_rounded,
          title: AppStrings.metaDiaria,
          subtitle: '$_metaDiaria minutos',
          trailing: SizedBox(
            width: 120,
            child: Slider(
              value: _metaDiaria.toDouble(),
              min: 10,
              max: 120,
              divisions: 11,
              onChanged: (v) async {
                final m = v.round();
                await ref.read(perfilRepositoryProvider).updateMetaDiaria(m);
                setState(() => _metaDiaria = m);
              },
            ),
          ),
        ),
        _settingsTile(
          icon: Icons.dark_mode_rounded,
          title: 'Tema oscuro',
          subtitle: 'Recomendado para estudiar de noche (flashcards y toda la app)',
          trailing: Switch(
            value: _temaOscuro,
            onChanged: (v) async {
              await ref.read(perfilRepositoryProvider).toggleTemaOscuro(v);
              setState(() => _temaOscuro = v);
            },
          ),
        ),
        const SizedBox(height: 8),
        _settingsTile(
          icon: Icons.upload_rounded,
          title: AppStrings.exportarBackup,
          onTap: _exportBackup,
          iconColor: Colors.teal,
        ),
        _settingsTile(
          icon: Icons.download_rounded,
          title: AppStrings.importarBackup,
          onTap: _importBackup,
          iconColor: Colors.blue,
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: AppDecorations.accentCard(context),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.info_outline_rounded,
                      color: Theme.of(context).colorScheme.primary),
                  const SizedBox(width: 8),
                  Text(
                    AppStrings.disclaimerTitulo,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                AppStrings.disclaimerTexto,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(height: 1.5),
              ),
            ],
          ),
        ),
      ],
    );

    if (widget.embedded) {
      return Column(
        children: [
          GradientHeader(
            title: AppStrings.ajustes,
            subtitle: 'Personaliza tu experiencia de estudio',
          ),
          Expanded(child: content),
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.ajustes)),
      body: content,
    );
  }
}
