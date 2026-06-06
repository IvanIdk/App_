# Guía para programadores (Estudios Enfermería)

App Flutter **local** (sin IA en la nube): SQLite + Riverpod. Pensada para estudiar enfermería UC Perú.

## Estructura de carpetas (`lib/`)

| Carpeta | Qué hace |
|---------|----------|
| `main.dart` | Arranque: mensajes JSON, tema claro/oscuro, pantalla inicial |
| `config/` | Personalización (nombre, colores), tema, mensajes motivacionales |
| `core/` | Textos UI, constantes, utilidades, formatos de flashcard |
| `providers/` | **Riverpod**: conecta pantallas con base de datos y servicios |
| `data/database/` | **Drift/SQLite**: tablas y consultas (`tables.dart`, `app_database.dart`) |
| `data/repositories/` | Lógica de negocio (subir material, estudiar, perfil, estadísticas) |
| `data/models/` | Objetos temporales antes de guardar en BD |
| `features/` | Pantallas por flujo (home, ciclos, upload, study, progress, settings) |
| `services/file_parser/` | Extraer texto de PDF/DOCX/imágenes + OCR |
| `services/question_engine/` | Generar preguntas **sin IA** (reglas sobre el texto) |
| `services/flashcard_import/` | Importar HTML hecho en DeepSeek (flashcards + quiz) |
| `services/srs/` | Algoritmo SM-2 (repaso espaciado) |
| `widgets/` | Componentes reutilizables (tarjetas, gráficos, cabeceras) |

## Flujos principales

### 1. Subir material (PDF, Word, foto)

```
unidad_screen → upload_screen → FileParserService → QuestionEngine
→ review_questions_screen → MaterialRepository.guardarPreguntasGeneradas
```

- Si el PDF es escaneado: `OcrService` (ML Kit en el celular).
- Las preguntas se guardan en tablas `Preguntas` y `Flashcards`.

### 2. Importar HTML (DeepSeek)

```
unidad_screen → import_html_flashcards_screen → HtmlStudyImportParser
→ review_questions_screen → guardar en BD
```

- El usuario copia un prompt (`DeepseekFlashcardPrompt`) y pega el HTML generado.
- Parser detecta `class="flashcard"` y `class="pregunta"`.

### 3. Estudiar

```
study_screen → flashcard_session_screen | quiz_session_screen
→ EstudioRepository (registra intentos + SRS)
```

- **Quiz**: tras cada respuesta muestra feedback; al final `quiz_result_screen` con retroalimentación.
- **SRS**: tarjetas con fecha de próximo repaso en `SrsTarjetas`.

## Archivos que debes leer primero (orden)

1. `config/personalizacion.dart` — datos de la estudiante y rutas de assets  
2. `data/database/tables.dart` — modelo de datos  
3. `providers/app_providers.dart` — cómo se inyectan dependencias  
4. `data/repositories/material_repository.dart` — subida y guardado  
5. `services/question_engine/question_engine.dart` — orquestador de generadores  
6. `services/file_parser/file_parser_service.dart` — tipos de archivo  
7. `features/home/home_screen.dart` — navegación principal  
8. `features/study/quiz_session_screen.dart` — lógica de quiz con feedback  
9. `data/repositories/estudio_repository.dart` — quiz, flashcards, SRS  
10. `data/models/pregunta_generada.dart` — forma de una pregunta antes de guardar  

## Convenciones del proyecto

- **UI en español**: textos fijos en `core/strings.dart`; motivación en `assets/config/mensajes_personalizados.json`.
- **Sin commits automáticos** del agente salvo que lo pidas.
- **Repositorios**: una clase por dominio; no llamar `AppDatabase` desde pantallas (usar repositorio).
- **Preguntas generadas**: tipo en `core/constants.dart` (`TipoPregunta.flashcard`, etc.).

## ¿Está “refactorizado al 100%”?

**Funcional y organizado por capas**, pero no es un producto enterprise:

- Algunas pantallas son largas (home, quiz) — podrían extraerse más widgets.
- Varios parsers HTML comparten lógica (se centraliza en `html_parse_utils` y `collection_utils`).
- El motor de preguntas tiene varios generadores pequeños (intencional: fácil de ajustar por tipo de contenido).

Para cambios seguros: toca un flujo, sigue el repositorio, y prueba con `flutter run`.

## Comandos útiles

```bash
flutter pub get
flutter run
flutter analyze
flutter test
dart run build_runner build   # si cambias tablas Drift
```
