import 'package:emoria_anki_like/core/error/failures.dart';
import 'package:emoria_anki_like/core/usecases/usecase.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/entities/deck_entity.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/repository/deck_repo.dart';
import 'package:fpdart/fpdart.dart';

class GetDecks implements UseCase<List<DeckEntity>, GetDecksParams> {
  final DeckRepository deckRepository;
  const GetDecks(this.deckRepository);

  @override
  Future<Either<Failure, List<DeckEntity>>> call(GetDecksParams param) async {
    return await deckRepository.getDecks(parentDeckID: param.parentDeckId);
  }
}

class GetDecksParams {
  final String? parentDeckId;

  const GetDecksParams({this.parentDeckId});
}
