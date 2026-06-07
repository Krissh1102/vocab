import '../../domain/entities/word.dart';

class WordModel extends Word {
  const WordModel({
    required super.id,
    required super.word,
    required super.meaning,
    required super.translation,
    required super.createdAt,
  });

  factory WordModel.fromJson(Map<String, dynamic> json) {
    return WordModel(
      id: json['id'] as String,
      word: json['word'] as String,
      meaning: json['meaning'] as String,
      translation: json['translation'] as String,
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'] as String) ?? DateTime.now()
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'word': word,
        'meaning': meaning,
        'translation': translation,
        'createdAt': createdAt.toIso8601String(),
      };

  factory WordModel.fromEntity(Word entity) => WordModel(
        id: entity.id,
        word: entity.word,
        meaning: entity.meaning,
        translation: entity.translation,
        createdAt: entity.createdAt,
      );
}
