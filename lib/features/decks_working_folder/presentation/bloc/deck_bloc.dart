import 'package:bloc/bloc.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/entities/deck_entity.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/usecases/create_deck.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/usecases/delete_deck.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/usecases/get_deck_by_id.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/usecases/get_decks.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/usecases/update_deck.dart';
import 'package:meta/meta.dart';

part 'deck_event.dart';
part 'deck_state.dart';

class DeckBloc extends Bloc<DeckEvent, DeckState> {
  final GetDecks getDecks;
  final GetDeckById getDeckById;
  final CreateDeck createDeck;
  final UpdateDeck updateDeck;
  final DeleteDeck deleteDeck;

  DeckBloc({
    required this.getDecks,
    required this.getDeckById,
    required this.createDeck,
    required this.updateDeck,
    required this.deleteDeck,
  }) : super(DeckInitial()) {
    on<DeckGetDecks>(_onGetDecks);
    on<DeckGetDeckById>(_onGetDeckById);
    on<DeckCreateDeck>(_onCreateDeck);
    on<DeckUpdateDeck>(_onUpdateDeck);
    on<DeckDeleteDeck>(_onDeleteDeck);
  }

  Future<void> _onGetDecks(
    DeckGetDecks event,
    Emitter<DeckState> emit,
  ) async {
    emit(DeckLoading());

    final res = await getDecks(GetDecksParams(parentDeckId: event.parentDeckID));

    res.fold(
      (failure) => emit(DeckError(message: failure.message)),
      (decks) => emit(DeckLoaded(decks: decks, parentDeckID: event.parentDeckID)),
    );
  }

  Future<void> _onGetDeckById(
    DeckGetDeckById event,
    Emitter<DeckState> emit,
  ) async {
    emit(DeckLoading());

    final res = await getDeckById(GetDeckByIdParams(id: event.id));

    res.fold(
      (failure) => emit(DeckError(message: failure.message)),
      (deck) => emit(DeckSingleLoaded(deck: deck)),
    );
  }

  Future<void> _onCreateDeck(
    DeckCreateDeck event,
    Emitter<DeckState> emit,
  ) async {
    emit(DeckLoading());

    final res = await createDeck(CreateDeckParams(deckEntity: event.deckEntity));

    res.fold(
      (failure) => emit(DeckError(message: failure.message)),
      (deck) => emit(DeckActionSuccess(deck: deck)),
    );
  }

  Future<void> _onUpdateDeck(
    DeckUpdateDeck event,
    Emitter<DeckState> emit,
  ) async {
    emit(DeckLoading());

    final res = await updateDeck(UpdateDeckParams(deckEntity: event.deckEntity));

    res.fold(
      (failure) => emit(DeckError(message: failure.message)),
      (deck) => emit(DeckActionSuccess(deck: deck)),
    );
  }

  Future<void> _onDeleteDeck(
    DeckDeleteDeck event,
    Emitter<DeckState> emit,
  ) async {
    emit(DeckLoading());

    final res = await deleteDeck(DeleteDeckParams(id: event.id));

    res.fold(
      (failure) => emit(DeckError(message: failure.message)),
      (_) => emit(DeckDeleteSuccess()),
    );
  }
}
