part of 'vocabulary_bloc.dart';

abstract class VocabularyState extends Equatable {
  const VocabularyState();

  @override
  List<Object?> get props => [];
}

class VocabularyInitial extends VocabularyState {
  const VocabularyInitial();
}

class VocabularyLoading extends VocabularyState {
  const VocabularyLoading();
}

class VocabularyLoaded extends VocabularyState {
  const VocabularyLoaded({required this.words});

  final List<Word> words;

  @override
  List<Object?> get props => [words];
}

class VocabularyError extends VocabularyState {
  const VocabularyError({required this.message});

  final String message;

  @override
  List<Object?> get props => [message];
}

class VocabularyRefreshing extends VocabularyState {
  const VocabularyRefreshing({required this.words});

  final List<Word> words;

  @override
  List<Object?> get props => [words];
}

class WordAdding extends VocabularyState {
  const WordAdding({required this.words});

  final List<Word> words;

  @override
  List<Object?> get props => [words];
}

class WordAddSuccess extends VocabularyState {
  const WordAddSuccess({required this.words, required this.addedWord});

  final List<Word> words;
  final Word addedWord;

  @override
  List<Object?> get props => [words, addedWord];
}

class WordAddError extends VocabularyState {
  const WordAddError({required this.words, required this.message});

  final List<Word> words;
  final String message;

  @override
  List<Object?> get props => [words, message];
}
