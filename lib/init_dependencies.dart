import 'package:emoria_anki_like/core/secrets/app_secrets.dart';
import 'package:emoria_anki_like/features/auth/data/data_sources/auth_remote_data_supabase.dart';
import 'package:emoria_anki_like/features/auth/data/repository/auth_repository_implementation.dart';
import 'package:emoria_anki_like/features/auth/domain/repository/auth_repo.dart';
import 'package:emoria_anki_like/features/auth/domain/usecases/current_user.dart';
import 'package:emoria_anki_like/features/auth/domain/usecases/login_usecase.dart';
import 'package:emoria_anki_like/features/auth/domain/usecases/logout_user.dart';
import 'package:emoria_anki_like/features/auth/domain/usecases/update_name.dart';
import 'package:emoria_anki_like/features/auth/domain/usecases/user_sign_up.dart';
import 'package:emoria_anki_like/features/auth/presentation/bloc/auth_bloc_bloc.dart';
import 'package:emoria_anki_like/features/decks_working_folder/data/data_sources/deck_remote_source.dart';
import 'package:emoria_anki_like/features/decks_working_folder/data/repository/deck_repo_imp.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/repository/deck_repo.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/usecases/create_deck.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/usecases/delete_deck.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/usecases/get_deck_by_id.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/usecases/get_decks.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/usecases/update_deck.dart';
import 'package:emoria_anki_like/features/decks_working_folder/presentation/bloc/deck_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final serviceLocator = GetIt.instance;
Future<void> initDependencies() async {
  final supabasecon = await Supabase.initialize(
    url: AppSecrets.supabase_Variable,
    publishableKey: AppSecrets.supabase_PublishableKey,
  );

  serviceLocator.registerLazySingleton(() => supabasecon.client);
  _initAuth();
  _initDecks();
}

void _initAuth() {
  serviceLocator.registerFactory<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImp(serviceLocator()),
  );
  serviceLocator.registerFactory<AuthRepository>(
    () => AuthRepoImp(serviceLocator()),
  );
  serviceLocator.registerFactory(() => UserSignUp(serviceLocator()));
  serviceLocator.registerFactory(() => UserLogin(serviceLocator()));
  serviceLocator.registerFactory(() => CurrentUser(serviceLocator()));
  serviceLocator.registerFactory(() => LogoutUser(serviceLocator()));
  serviceLocator.registerFactory(() => UpdateName(serviceLocator()));
  serviceLocator.registerLazySingleton(
    () => AuthBlocBloc(
      currentUser: serviceLocator(),
      userSignUp: serviceLocator(),
      userLogin: serviceLocator(),
      logoutUser: serviceLocator(),
      updateName: serviceLocator(),
    ),
  );
}

void _initDecks() {
  // Data sources
  serviceLocator.registerFactory<DeckRemoteSource>(
    () => DeckRemoteImp(serviceLocator()),
  );

  // Repository
  serviceLocator.registerFactory<DeckRepository>(
    () => DeckRepoImp(serviceLocator()),
  );

  // Use cases
  serviceLocator.registerFactory(() => GetDecks(serviceLocator()));
  serviceLocator.registerFactory(() => GetDeckById(serviceLocator()));
  serviceLocator.registerFactory(() => CreateDeck(serviceLocator()));
  serviceLocator.registerFactory(() => UpdateDeck(serviceLocator()));
  serviceLocator.registerFactory(() => DeleteDeck(serviceLocator()));

  // Bloc
  serviceLocator.registerFactory(
    () => DeckBloc(
      getDecks: serviceLocator(),
      getDeckById: serviceLocator(),
      createDeck: serviceLocator(),
      updateDeck: serviceLocator(),
      deleteDeck: serviceLocator(),
    ),
  );
}
