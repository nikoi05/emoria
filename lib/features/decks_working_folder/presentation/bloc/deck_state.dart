part of 'deck_bloc.dart';

@immutable
sealed class DeckState {}

final class DeckInitial extends DeckState {}

final class DeckLoading extends DeckState {}

final class DeckLoaded extends DeckState {
  final List<DeckEntity> decks;
  final String? parentDeckID;

  DeckLoaded({required this.decks, required this.parentDeckID});
}

final class DeckSingleLoaded extends DeckState {
  final DeckEntity deck;

  DeckSingleLoaded({required this.deck});
}

final class DeckActionSuccess extends DeckState {
  final DeckEntity deck;

  DeckActionSuccess({required this.deck});
}

final class DeckDeleteSuccess extends DeckState {}

final class DeckError extends DeckState {
  final String message;

  DeckError({required this.message});
}
