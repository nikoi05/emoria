import 'package:emoria_anki_like/core/error/failures.dart';
import 'package:emoria_anki_like/core/usecases/usecase.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/entities/deck_entity.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/repository/deck_repo.dart';
import 'package:fpdart/fpdart.dart';

class UpdateDeck implements UseCase<DeckEntity, UpdateDeckParams> {
  final DeckRepository deckRepository;
  const UpdateDeck(this.deckRepository);

  @override
  Future<Either<Failure, DeckEntity>> call(UpdateDeckParams param) async {
    return await deckRepository.updateDeck(deckEntity: param.deckEntity);
  }
}

class UpdateDeckParams {
  final DeckEntity deckEntity;

  const UpdateDeckParams({required this.deckEntity});
}
