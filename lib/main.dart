import 'package:emoria_anki_like/config/routes/app_routes.dart';
import 'package:emoria_anki_like/features/auth/presentation/bloc/auth_bloc_bloc.dart';
import 'package:emoria_anki_like/features/decks_working_folder/presentation/bloc/deck_bloc.dart';
import 'package:emoria_anki_like/init_dependencies.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();
  runApp(MultiBlocProvider(
    providers: [
      BlocProvider(create: (_)=> serviceLocator<AuthBlocBloc>()),
      BlocProvider(create: (_)=> serviceLocator<DeckBloc>())
    ],
     child: MyApp(),
    
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.splash,
      onGenerateRoute: AppRoutes.generateRoute,
    );
  }
}
