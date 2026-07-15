import 'package:emoria_anki_like/core/error/failures.dart';
import 'package:emoria_anki_like/core/usecases/usecase.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/repository/deck_repo.dart';
import 'package:fpdart/fpdart.dart';

class DeleteDeck implements UseCase<void, DeleteDeckParams> {
  final DeckRepository deckRepository;
  const DeleteDeck(this.deckRepository);

  @override
  Future<Either<Failure, void>> call(DeleteDeckParams param) async {
    return await deckRepository.deleteDeck(id: param.id);
  }
}

class DeleteDeckParams {
  final String id;

  const DeleteDeckParams({required this.id});
}
