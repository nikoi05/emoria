import 'package:emoria_anki_like/core/error/exceptions.dart';
import 'package:emoria_anki_like/core/error/failures.dart';
import 'package:fpdart/fpdart.dart';
import 'package:emoria_anki_like/features/decks_working_folder/data/data_sources/deck_remote_source.dart';

import 'package:emoria_anki_like/features/decks_working_folder/domain/entities/deck_entity.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/repository/deck_repo.dart';


//implementation of repo

class DeckRepoImp implements DeckRepository {
  final DeckRemoteSource deckRemoteSource;
  const DeckRepoImp(this.deckRemoteSource);

  @override
  Future<Either<Failure, List<DeckEntity>>> getDecks({required String? parentDeckID}) async {
    try {
      final decks = await deckRemoteSource.getDecks(parentDeckID: parentDeckID);
      return right(decks);
    } on DeckException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, DeckEntity>> getDeckById({required String id}) async {
    try {
      final deck = await deckRemoteSource.getDeckById(id: id);
      return right(deck);
    } on DeckException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, DeckEntity>> createDeck({required DeckEntity deckEntity}) async {
    try {
      final deck = await deckRemoteSource.createDeck(deckModel: deckEntity as dynamic);
      return right(deck);
    } on DeckException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, DeckEntity>> updateDeck({required DeckEntity deckEntity}) async {
    try {
      final deck = await deckRemoteSource.updateDeck(deckModel: deckEntity as dynamic);
      return right(deck);
    } on DeckException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> deleteDeck({required String id}) async {
    try {
      await deckRemoteSource.deleteDeck(id: id);
      return right(null);
    } on DeckException catch (e) {
      return left(Failure(e.message));
    }
  }
}