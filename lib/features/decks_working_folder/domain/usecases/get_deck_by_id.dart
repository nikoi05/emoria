import 'package:emoria_anki_like/core/error/failures.dart';
import 'package:emoria_anki_like/core/usecases/usecase.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/entities/deck_entity.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/repository/deck_repo.dart';
import 'package:fpdart/fpdart.dart';

class GetDeckById implements UseCase<DeckEntity, GetDeckByIdParams> {
  final DeckRepository deckRepository;
  const GetDeckById(this.deckRepository);

  @override
  Future<Either<Failure, DeckEntity>> call(GetDeckByIdParams param) async {
    return await deckRepository.getDeckById(id: param.id);
  }
}

class GetDeckByIdParams {
  final String id;

  const GetDeckByIdParams({required this.id});
}
