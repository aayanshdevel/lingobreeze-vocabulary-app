class Word {
  final String id;
  final String word;
  final String meaning;
  final String translation;

  Word({
    required this.id,
    required this.word,
    required this.meaning,
    required this.translation,
  });

  factory Word.fromJson(Map<String, dynamic> json) {
    return Word(
      id: json['id'],
      word: json['word'],
      meaning: json['meaning'],
      translation: json['translation'],
    );
  }
}