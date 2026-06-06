/// Textos fijos de la interfaz en español.
///
/// Centraliza etiquetas de botones, títulos y mensajes de UI.
/// No incluye mensajes motivacionales (ver mensajes_personalizados.json).
library;

class AppStrings {
  AppStrings._();

  static const appTitle = 'Estudios Enfermeria';
  static const inicio = 'Inicio';
  static const ciclos = 'Ciclos';
  static const progreso = 'Progreso';
  static const ajustes = 'Ajustes';
  static const hola = 'Hola';
  static const repasosPendientes = 'Repasos pendientes hoy';
  static const sinRepasos = 'No hay repasos pendientes. ¡Buen trabajo!';
  static const miCicloActual = 'Mi ciclo actual';
  static const verTodosCiclos = 'Ver todos los ciclos';
  static const creditos = 'créditos';
  static const unidades = 'Unidades';
  static const nuevaUnidad = 'Nueva unidad';
  static const nombreUnidad = 'Nombre de la unidad';
  static const crear = 'Crear';
  static const cancelar = 'Cancelar';
  static const guardar = 'Guardar';
  static const eliminar = 'Eliminar';
  static const editar = 'Editar';
  static const materiales = 'Materiales';
  static const eliminarMaterial = 'Eliminar material';
  static const confirmarEliminarMaterial =
      '¿Eliminar este material? Se borrarán también las preguntas y flashcards generadas desde él.';
  static const materialEliminado = 'Material eliminado';
  static const errorEliminarMaterial = 'No se pudo eliminar el material';
  static const preguntas = 'Preguntas';
  static const flashcards = 'Flashcards';
  static const subirMaterial = 'Subir material';
  static const seleccionarArchivo = 'Seleccionar archivo';
  static const formatosSoportados =
      'PDF · Word · TXT · Markdown · CSV · RTF · JPG · PNG · WebP';
  static const ocrProcesando = 'Leyendo texto con OCR (PDF escaneado)…';
  static const ocrPagina = 'OCR página';
  static const generarPreguntas = 'Generar preguntas';
  static const revisarPreguntas = 'Revisar preguntas';
  static const confirmarGuardar = 'Guardar seleccionadas';
  static const estudiar = 'Estudiar';
  static const modoFlashcards = 'Flashcards';
  static const modoQuiz = 'Quiz';
  static const modoRepasoErrores = 'Repaso de errores';
  static const modoSimulacro = 'Simulacro';
  static const iniciar = 'Iniciar';
  static const siguiente = 'Siguiente';
  static const respuestaCorrectaEs = 'Respuesta correcta';
  static const tuRespuesta = 'Tu respuesta';
  static const retroalimentacion = 'Retroalimentación';
  static const verRetroalimentacion = 'Ver detalle de respuestas';
  static const acertaste = '¡Correcto!';
  static const fallaste = 'Incorrecto';
  static const explicacionLabel = 'Explicación';
  static const finalizar = 'Finalizar';
  static const acierto = 'Correcto';
  static const fallo = 'Incorrecto';
  static const resultado = 'Resultado';
  static const aciertos = 'Aciertos';
  static const racha = 'Racha de días';
  static const debilidades = 'Conceptos a reforzar';
  static const sinDebilidades = 'Sin debilidades detectadas aún';
  static const exportarBackup = 'Exportar backup';
  static const importarBackup = 'Importar backup';
  static const metaDiaria = 'Meta diaria (minutos)';
  static const cambiarCiclo = 'Ciclo académico actual';
  static const disclaimerTitulo = 'Aviso importante';
  static const disclaimerTexto =
      'Esta app es una herramienta de estudio personal. '
      'No sustituye criterio clínico, protocolos institucionales '
      'ni supervisión docente. Ante duda, consulta fuentes oficiales '
      'y tu profesor.';
  static const verdadero = 'Verdadero';
  static const falso = 'Falso';
  static const escribeRespuesta = 'Escribe tu respuesta';
  static const verificar = 'Verificar';
  static const volver = 'Volver';
  static const ciclo = 'Ciclo';
  static const curso = 'Curso';
  static const unidad = 'Unidad';
  static const sinMateriales = 'Aún no hay materiales en esta unidad';
  static const sinPreguntas = 'No hay preguntas. Sube material o genera preguntas.';
  static const sinPreguntasQuizHint =
      'Al guardar, incluye preguntas de Quiz (V/F u opción múltiple), no solo flashcards.';
  static const pdfTextoBajoCalidad =
      'El PDF se leyó con poca claridad. Prueba DOCX/TXT o un PDF con texto seleccionable.';
  static const pegarTextoMaterial =
      'Pegar texto del documento (si el PDF no se lee bien)';
  static const pegarTextoMaterialHint =
      'Copia el contenido desde Word o selecciona texto en el PDF y pégalo aquí…';
  static const pegarTextoMaterialAyuda =
      'Recomendado para PDFs escaneados o con sellos. Mínimo unos párrafos.';
  static const seleccionaUnidad = 'Selecciona una unidad';
  static const procesando = 'Procesando material...';
  static const errorArchivo = 'No se pudo leer el archivo';
  static const preguntasGeneradas = 'Preguntas generadas';
  static const activa = 'Activa';
  static const tipoPregunta = 'Tipo';
  static const backupExportado = 'Backup exportado correctamente';
  static const backupImportado = 'Backup importado correctamente';
  static const errorBackup = 'Error al procesar backup';
  static const minutosEstudiados = 'Minutos estudiados hoy';
  static const dashboard = 'Panel de estudio';
  static const dashboardSubtitle = 'Estadísticas, racha y áreas a reforzar';
  static const precisionGlobal = 'Precisión global';
  static const repasoEspaciado = 'Repaso SRS';
  static const iniciarRepaso = 'Iniciar repaso pendiente';
  static const contenidoApp = 'Contenido';
  static const preguntasActivas = 'Preguntas activas';
  static const logrosRecientes = 'Logros recientes';
  static const sinLogros = 'Completa un quiz para desbloquear logros';
  static const tecnicasAprendizaje = 'Técnicas de aprendizaje';
  static const reforzarTema = 'Reforzar este tema';
  static const verCiclos = 'Ir a mis ciclos';
  static const importarHtml = 'Importar HTML (IA)';
  static const importarHtmlAyuda =
      'Pega el HTML que generaste en DeepSeek (u otra IA) para tarjetas más precisas.';
  static const importarHtmlAyudaQuiz =
      'Flashcards + preguntas de quiz y simulacro. Pega el HTML generado con el prompt de la app.';
  static const promptDeepSeek = 'Prompt para DeepSeek / ChatGPT';
  static const promptDeepSeekAyuda =
      'Copia este texto, pégalo en la IA con tu material de estudio y pide el HTML aquí.';
  static const copiarPrompt = 'Copiar prompt';
  static const promptCopiado = 'Prompt copiado al portapapeles';
  static const pegarHtml = 'Pegar HTML de flashcards';
  static const pegarHtmlHint =
      '<div class="flashcard">\n  <div class="front">...</div>\n  <div class="back">...</div>\n</div>';
  static const vistaPreviaHtml = 'Detectar tarjetas en el HTML';
  static const importarTarjetas = 'Revisar e importar tarjetas';
  static const htmlSinTarjetas =
      'No se detectaron tarjetas. Revisa el formato o copia el prompt sugerido.';
  static const htmlSinContenido =
      'No se detectó contenido. Incluye flashcards y/o preguntas con class="pregunta".';
}
