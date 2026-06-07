import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/word.dart';
import '../../domain/usecases/get_words_usecase.dart';
import '../../domain/usecases/add_word_usecase.dart';

part 'vocabulary_event.dart';
part 'vocabulary_state.dart';

class VocabularyBloc extends Bloc<VocabularyEvent, VocabularyState> {
  VocabularyBloc({
    required this.getWordsUseCase,
    required this.addWordUseCase,
  }) : super(const VocabularyInitial()) {
    on<LoadWordsEvent>(_onLoadWords);
    on<RefreshWordsEvent>(_onRefreshWords);
    on<AddWordEvent>(_onAddWord);
  }

  final GetWordsUseCase getWordsUseCase;
  final AddWordUseCase addWordUseCase;

  Future<void> _onLoadWords(
    LoadWordsEvent event,
    Emitter<VocabularyState> emit,
  ) async {
    emit(const VocabularyLoading());
    try {
      final words = await getWordsUseCase();
      emit(VocabularyLoaded(words: words));
    } catch (e) {
      emit(VocabularyError(message: _errorMessage(e)));
    }
  }

  Future<void> _onRefreshWords(
    RefreshWordsEvent event,
    Emitter<VocabularyState> emit,
  ) async {
    final currentWords = _currentWords;
    emit(VocabularyRefreshing(words: currentWords));
    try {
      final words = await getWordsUseCase();
      emit(VocabularyLoaded(words: words));
    } catch (e) {
      emit(VocabularyError(message: _errorMessage(e)));
    }
  }

  Future<void> _onAddWord(
    AddWordEvent event,
    Emitter<VocabularyState> emit,
  ) async {
    final currentWords = _currentWords;
    emit(WordAdding(words: currentWords));
    try {
      final newWord = await addWordUseCase(AddWordParams(
        word: event.word,
        meaning: event.meaning,
        translation: event.translation,
      ));
      final updatedWords = [newWord, ...currentWords];
      emit(WordAddSuccess(words: updatedWords, addedWord: newWord));
    } catch (e) {
      emit(WordAddError(words: currentWords, message: _errorMessage(e)));
    }
  }

  List<Word> get _currentWords {
    final s = state;
    if (s is VocabularyLoaded) return s.words;
    if (s is WordAdding) return s.words;
    if (s is WordAddSuccess) return s.words;
    if (s is WordAddError) return s.words;
    if (s is VocabularyRefreshing) return s.words;
    return [];
  }

  String _errorMessage(Object e) {
    // Could be a DioException, FirebaseException, or generic
    return e.toString().contains('SocketException') ||
            e.toString().contains('Connection refused')
        ? 'Could not connect to server. Check your network.'
        : 'Something went wrong. Please try again.';
  }
}
