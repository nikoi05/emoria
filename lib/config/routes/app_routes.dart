import 'package:emoria_anki_like/config/routes/slide_page.dart';
import 'package:emoria_anki_like/features/Landing/presentation/pages/landing.dart';
import 'package:emoria_anki_like/features/auth/presentation/pages/loginpage.dart';
import 'package:emoria_anki_like/features/auth/presentation/pages/registerpage.dart';
import 'package:emoria_anki_like/features/dashboard/presentation/pages/dashboard.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/entities/deck_entity.dart';
import 'package:emoria_anki_like/features/decks_working_folder/presentation/bloc/deck_bloc.dart';
import 'package:emoria_anki_like/features/decks_working_folder/presentation/widgets/create_deck_form.dart';
import 'package:emoria_anki_like/features/decks_working_folder/presentation/pages/deck_detail_page.dart';
import 'package:emoria_anki_like/features/decks_working_folder/presentation/pages/deck_list_page.dart';
import 'package:emoria_anki_like/features/splash/presentation/pages/splashpage.dart';
import 'package:emoria_anki_like/init_dependencies.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRoutes {
  static const splash = '/';
  static const landing = '/landing';
  static const register = '/register';
  static const login = '/login';
  static const dashboard = '/dashboard';
  static const deckList = '/decks';
  static const deckDetail = '/decks/detail';
  static const createDeck = '/decks/create';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const SplashPage(),
        );

      case landing:
        return SlidePageRoute(page: const LandingPage(), settings: settings);

      case register:
        return SlidePageRoute(page: const RegisterPage(), settings: settings);

      case login:
        return SlidePageRoute(page: const LoginPage(), settings: settings);

      case dashboard:
        return SlidePageRoute(page: const DashboardPage(), settings: settings);

      // Push the full-screen deck list (top-level or sub-decks via parentDeckId arg)
      case deckList:
        final parentDeckId = settings.arguments as String?;
        return SlidePageRoute(
          settings: settings,
          page: BlocProvider.value(
            value: serviceLocator<DeckBloc>(),
            child: DeckListPage(parentDeckId: parentDeckId),
          ),
        );

      // Push the deck detail page — requires a DeckEntity argument
      case deckDetail:
        final deck = settings.arguments as DeckEntity;
        return SlidePageRoute(
          settings: settings,
          page: BlocProvider.value(
            value: serviceLocator<DeckBloc>(),
            child: DeckDetailPage(deck: deck),
          ),
        );

      // Push the create deck page — passes the existing DeckBloc instance
      case createDeck:
        return RawDialogRoute<bool>(
          settings: settings,
          barrierDismissible: true,
          barrierColor: Colors.black54,
          pageBuilder: (_, __, ___) => BlocProvider.value(
            value: serviceLocator<DeckBloc>(),
            child: const CreateDeckModal(),
          ),
        );

      default:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Route not found'))),
        );
    }
  }
}
