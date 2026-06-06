/// Archivo principal de personalización.
///
/// Edita este archivo para cambiar nombre, colores, ciclo académico
/// y metas de la estudiante. Los comentarios explican el uso de cada valor.
library;

/// Nombre mostrado en pantalla de inicio y mensajes motivacionales.
const String kNombreEstudiante = 'Ana';

/// Ciclo académico actual según plan UC (01-10).
const String kCicloActual = '04';

/// Color principal de la app en hexadecimal sin el símbolo #.
const String kColorPrimario = '8B7CF6';

/// Color de acento para botones secundarios y celebraciones.
const String kColorAcento = 'F4A896';

/// Ruta al JSON de mensajes motivacionales dentro de assets.
const String kMensajesAssetPath = 'assets/config/mensajes_personalizados.json';

/// Ruta al plan de estudios UC precargado.
const String kPlanUcAssetPath = 'assets/data/plan_uc_enfermeria.json';

/// Meta diaria de estudio en minutos (barra de progreso en inicio).
const int kMetaDiariaMinutos = 30;

/// Umbral mínimo de aciertos (%) para mostrar celebración con confeti.
const int kUmbralCelebracion = 70;

/// Nombre de la universidad mostrado en ajustes.
const String kUniversidad = 'Universidad Continental';

/// Nombre de la carrera mostrado en ajustes.
const String kCarrera = 'Enfermería';
