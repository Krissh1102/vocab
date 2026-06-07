import '../entities/word.dart';
import '../repositories/vocabulary_repository.dart';

class AddWordParams {
  const AddWordParams({
    required this.word,
    required this.meaning,
    required this.translation,
  });

  final String word;
  final String meaning;
  final String translation;
}

class AddWordUseCase {
  const AddWordUseCase({required this.repository});

  final VocabularyRepository repository;

  Future<Word> call(AddWordParams params) => repository.addWord(
        word: params.word,
        meaning: params.meaning,
        translation: params.translation,
      );
}
