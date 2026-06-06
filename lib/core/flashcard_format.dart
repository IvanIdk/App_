/// Formato de texto para flashcards estructuradas (título + subtítulo).
library;

class FlashcardFormat {
  FlashcardFormat._();

  static String encodeFrente(String title, String subtitle) => '$title|||$subtitle';
}
