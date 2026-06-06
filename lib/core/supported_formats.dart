/// Formatos de archivo soportados para subir material.
library;

class SupportedFormats {
  SupportedFormats._();

  static const pickerExtensions = [
    'pdf',
    'txt',
    'docx',
    'md',
    'markdown',
    'csv',
    'rtf',
    'jpg',
    'jpeg',
    'png',
    'webp',
    'heic',
  ];

  static const displayLabel =
      'PDF · Word · TXT · Markdown · CSV · RTF · JPG · PNG · WebP';

  static const imageExt = {'jpg', 'jpeg', 'png', 'webp', 'heic'};

  static const textExt = {'txt', 'md', 'markdown', 'csv', 'rtf'};

  static bool isImage(String ext) => imageExt.contains(ext);

  static bool isPlainText(String ext) => textExt.contains(ext);
}
