import '../entities/word.dart';

abstract class VocabularyRepository {
  /// Fetches all words from the remote API.
  Future<List<Word>> getWords();

  /// Adds a new word via the remote API.
  Future<Word> addWord({
    required String word,
    required String meaning,
    required String translation,
  });
}
