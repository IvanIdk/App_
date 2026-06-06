/// Punto de entrada de la app **Estudios Enfermería**.
///
/// Responsabilidades:
/// 1. Inicializar mensajes motivacionales desde JSON ([MensajesLoader]).
/// 2. Envolver la app en [ProviderScope] (Riverpod).
/// 3. Aplicar tema claro/oscuro según el perfil en SQLite.
///
/// La pantalla inicial es [HomeScreen] (4 pestañas: Inicio, Ciclos, Progreso, Ajustes).
/// Ver también: `lib/GUIA_DESARROLLADOR.md`.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'config/mensajes_loader.dart';
import 'config/theme.dart';
import 'core/strings.dart';
import 'features/home/home_screen.dart';
import 'providers/app_providers.dart';

/// Arranque: obligatorio cargar assets antes de [runApp].
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await MensajesLoader.init();

  runApp(const ProviderScope(child: EstudioAnaApp()));
}

/// Raíz de MaterialApp; el tema oscuro viene del perfil en base de datos.
class EstudioAnaApp extends ConsumerWidget {
  const EstudioAnaApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Espera a que existan ciclos/cursos del plan UC (primera ejecución).
    final init = ref.watch(appInitProvider);
    final perfilAsync = ref.watch(perfilRepositoryProvider).watchPerfil();

    return StreamBuilder(
      stream: perfilAsync,
      builder: (context, snapshot) {
        final temaOscuro = snapshot.data?.temaOscuro ?? false;

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: AppStrings.appTitle,
          theme: buildAppTheme(),
          darkTheme: buildAppDarkTheme(),
          themeMode: temaOscuro ? ThemeMode.dark : ThemeMode.light,
          home: init.when(
            data: (_) => const HomeScreen(),
            loading: () => const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            ),
            error: (e, _) => Scaffold(
              body: Center(child: Text('Error al iniciar: $e')),
            ),
          ),
        );
      },
    );
  }
}
