import '../entities/word.dart';
import '../repositories/vocabulary_repository.dart';

class GetWordsUseCase {
  const GetWordsUseCase({required this.repository});

  final VocabularyRepository repository;

  Future<List<Word>> call() => repository.getWords();
}
