import '../../domain/entities/word.dart';
import '../../domain/repositories/vocabulary_repository.dart';
import '../datasources/vocabulary_remote_datasource.dart';
import '../datasources/vocabulary_local_datasource.dart';
import '../models/word_model.dart';

class VocabularyRepositoryImpl implements VocabularyRepository {
  const VocabularyRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  final VocabularyRemoteDataSource remoteDataSource;
  final VocabularyLocalDataSource localDataSource;

  @override
  Future<List<Word>> getWords() async {
    final words = await remoteDataSource.getWords();
    localDataSource.cacheWords(words);
    return words;
  }

  @override
  Future<Word> addWord({
    required String word,
    required String meaning,
    required String translation,
  }) async {
    final newWord = await remoteDataSource.addWord(
      word: word,
      meaning: meaning,
      translation: translation,
    );

    // Update local cache
    final cached = localDataSource.getCachedWords() ?? [];
    localDataSource.cacheWords([newWord, ...cached]);

    return newWord;
  }
}
