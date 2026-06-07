import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../features/vocabulary/data/datasources/vocabulary_remote_datasource.dart';
import '../../features/vocabulary/data/datasources/vocabulary_local_datasource.dart';
import '../../features/vocabulary/data/repositories/vocabulary_repository_impl.dart';
import '../../features/vocabulary/domain/repositories/vocabulary_repository.dart';
import '../../features/vocabulary/domain/usecases/get_words_usecase.dart';
import '../../features/vocabulary/domain/usecases/add_word_usecase.dart';
import '../../features/vocabulary/presentation/bloc/vocabulary_bloc.dart';

final sl = GetIt.instance;

void setupServiceLocator() {
  // External
  sl.registerLazySingleton<Dio>(() {
    final dio = Dio(BaseOptions(
      baseUrl: const String.fromEnvironment(
        'API_BASE_URL',
        defaultValue: 'http://10.0.2.2:3000', 
      ),
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {'Content-Type': 'application/json'},
    ));
    return dio;
  });

  // Data sources
  sl.registerLazySingleton<VocabularyRemoteDataSource>(
    () => VocabularyRemoteDataSourceImpl(dio: sl()),
  );
  sl.registerLazySingleton<VocabularyLocalDataSource>(
    () => VocabularyLocalDataSourceImpl(),
  );

  // Repository
  sl.registerLazySingleton<VocabularyRepository>(
    () => VocabularyRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetWordsUseCase(repository: sl()));
  sl.registerLazySingleton(() => AddWordUseCase(repository: sl()));

  // BLoC
  sl.registerFactory(
    () => VocabularyBloc(
      getWordsUseCase: sl(),
      addWordUseCase: sl(),
    ),
  );
}
