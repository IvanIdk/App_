# Estudio Ana — App personalizada de estudio

App Flutter Android para **Ana**, estudiante de Enfermería en **Universidad Continental (Perú)**, Ciclo 4.

- Material local (SQLite + archivos)
- Generación de preguntas **sin IA en la nube** (reglas automáticas + OCR local en el celular)
- Organización: Ciclo → Curso → Unidad
- Repaso espaciado (SM-2), flashcards, quiz, simulacro
- Mensajes motivacionales y celebraciones

## Personalización

### 1. `lib/config/personalizacion.dart`

Edita nombre, ciclo, colores y meta diaria. Cada constante tiene comentario `///` explicando su uso.

### 2. `assets/config/mensajes_personalizados.json`

Mensajes motivacionales por categoría. La clave `_comentarios` documenta cada sección (ignorada en runtime).

Puedes pedir a una IA: *"Genera variantes para mensajes_personalizados.json en español para estudiante de enfermería"* y pegar el resultado.

### 3. Plan UC

`assets/data/plan_uc_enfermeria.json` contiene ciclos 01–10 precargados. Las unidades se crean manualmente en la app.

### 4. PDF escaneado (solo imagen)

Si el PDF no deja seleccionar texto, la app usa **OCR local** (Google ML Kit en el dispositivo): convierte cada página en imagen y lee las letras **sin enviar el archivo a internet**. El proceso puede tardar 1–3 minutos. También puedes subir una **foto JPG/PNG** del documento o pegar el texto a mano.

## Ejecutar

```bash
cd C:\App_Estudio\app_estudios
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

## Disclaimer

Herramienta de estudio personal. No sustituye criterio clínico ni supervisión docente.
