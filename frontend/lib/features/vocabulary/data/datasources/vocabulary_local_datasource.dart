import '../models/word_model.dart';

abstract class VocabularyLocalDataSource {
  List<WordModel>? getCachedWords();
  void cacheWords(List<WordModel> words);
  void clearCache();
}

class VocabularyLocalDataSourceImpl implements VocabularyLocalDataSource {
  List<WordModel>? _cachedWords;

  @override
  List<WordModel>? getCachedWords() => _cachedWords;

  @override
  void cacheWords(List<WordModel> words) {
    _cachedWords = words;
  }

  @override
  void clearCache() {
    _cachedWords = null;
  }
}
