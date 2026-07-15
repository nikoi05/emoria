part of 'deck_bloc.dart';

@immutable
sealed class DeckEvent {

}

final class DeckGetDecks extends DeckEvent {
  final String? parentDeckID;

  DeckGetDecks({required this.parentDeckID});
}

final class DeckGetDeckById extends DeckEvent {
  final String id;

  DeckGetDeckById({required this.id});
}

final class DeckCreateDeck extends DeckEvent {
  final DeckEntity deckEntity;

  DeckCreateDeck({required this.deckEntity});
}

final class DeckUpdateDeck extends DeckEvent {
  final DeckEntity deckEntity;

  DeckUpdateDeck({required this.deckEntity});
}

final class DeckDeleteDeck extends DeckEvent {
  final String id;

  DeckDeleteDeck({required this.id});
}
