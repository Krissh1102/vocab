import 'package:dio/dio.dart';

import '../models/word_model.dart';

abstract class VocabularyRemoteDataSource {
  Future<List<WordModel>> getWords();
  Future<WordModel> addWord({
    required String word,
    required String meaning,
    required String translation,
  });
}

class VocabularyRemoteDataSourceImpl implements VocabularyRemoteDataSource {
  const VocabularyRemoteDataSourceImpl({required this.dio});

  final Dio dio;

  @override
  Future<List<WordModel>> getWords() async {
    final response = await dio.get('/words');
    final json = response.data as Map<String, dynamic>;
    final data = json['data'] as List<dynamic>;
    return data
        .map((item) => WordModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<WordModel> addWord({
    required String word,
    required String meaning,
    required String translation,
  }) async {
    final response = await dio.post(
      '/words',
      data: {'word': word, 'meaning': meaning, 'translation': translation},
    );
    final json = response.data as Map<String, dynamic>;
    return WordModel.fromJson(json['data'] as Map<String, dynamic>);
  }
}
