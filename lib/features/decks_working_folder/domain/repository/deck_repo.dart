import 'package:fpdart/fpdart.dart';
import 'package:emoria_anki_like/core/error/failures.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/entities/deck_entity.dart';


abstract interface class DeckRepository {
  Future<Either<Failure, List<DeckEntity>>> getDecks({required String? parentDeckID});
  Future<Either<Failure, DeckEntity>> getDeckById({required String id});
  Future<Either<Failure, DeckEntity>> createDeck({required DeckEntity deckEntity});
  Future<Either<Failure, DeckEntity>> updateDeck({required DeckEntity deckEntity});
  Future<Either<Failure, void>> deleteDeck({required String id});
}