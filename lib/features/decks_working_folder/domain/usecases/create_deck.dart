import 'package:emoria_anki_like/core/error/failures.dart';
import 'package:emoria_anki_like/core/usecases/usecase.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/entities/deck_entity.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/repository/deck_repo.dart';
import 'package:fpdart/fpdart.dart';

class CreateDeck implements UseCase<DeckEntity, CreateDeckParams> {
  final DeckRepository deckRepository;
  const CreateDeck(this.deckRepository);

  @override
  Future<Either<Failure, DeckEntity>> call(CreateDeckParams param) async {
    return await deckRepository.createDeck(deckEntity: param.deckEntity);
  }
}

class CreateDeckParams {
  final DeckEntity deckEntity;

  const CreateDeckParams({required this.deckEntity});
}
