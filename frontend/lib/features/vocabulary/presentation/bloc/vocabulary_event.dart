part of 'vocabulary_bloc.dart';

abstract class VocabularyEvent extends Equatable {
  const VocabularyEvent();

  @override
  List<Object?> get props => [];
}

class LoadWordsEvent extends VocabularyEvent {
  const LoadWordsEvent();
}

class RefreshWordsEvent extends VocabularyEvent {
  const RefreshWordsEvent();
}

class AddWordEvent extends VocabularyEvent {
  const AddWordEvent({
    required this.word,
    required this.meaning,
    required this.translation,
  });

  final String word;
  final String meaning;
  final String translation;

  @override
  List<Object?> get props => [word, meaning, translation];
}
