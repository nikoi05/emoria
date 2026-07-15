import 'package:emoria_anki_like/config/routes/app_routes.dart';
import 'package:emoria_anki_like/features/auth/presentation/bloc/auth_bloc_bloc.dart';
import 'package:emoria_anki_like/features/dashboard/presentation/pages/dashboard_home_page.dart';
import 'package:emoria_anki_like/features/dashboard/presentation/pages/progress_page.dart';
import 'package:emoria_anki_like/features/dashboard/presentation/widgets/bottom_nav.dart';
import 'package:emoria_anki_like/features/dashboard/presentation/widgets/name_prompt_dialog.dart';
import 'package:emoria_anki_like/features/decks_working_folder/presentation/bloc/deck_bloc.dart';
import 'package:emoria_anki_like/features/decks_working_folder/presentation/widgets/deck_list_tab.dart';
import 'package:emoria_anki_like/features/profile/presentation/pages/profile_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _currentIndex = 0;
  bool _hasShownNamePrompt = false;

  // IndexedStack keeps all tabs alive — no rebuilds on tab switch
  static final List<Widget> _pages = [
    const DashboardHomePage(),
    const DeckListTab(),
    const ProgressPage(),
    const ProfilePage(),
  ];

  @override
  void initState() {
    super.initState();
    context.read<AuthBlocBloc>().add(AuthGetCurrentUser());
    context.read<DeckBloc>().add(DeckGetDecks(parentDeckID: null));
  }

  void _switchTab(int index) => setState(() => _currentIndex = index);

  void _openCreateDeck() {
    final bloc = context.read<DeckBloc>();
    Navigator.pushNamed(context, AppRoutes.createDeck).then((_) {
      if (mounted) bloc.add(DeckGetDecks(parentDeckID: null));
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBlocBloc, AuthBlocState>(
      listener: (context, state) {
        if (state is AuthSuccess && !_hasShownNamePrompt) {
          if (state.u.name.trim().isEmpty) {
            _hasShownNamePrompt = true;
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) showNamePromptDialog(context);
            });
          }
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F4F2),
        body: SafeArea(
          child: IndexedStack(index: _currentIndex, children: _pages),
        ),
        // FAB visible on all tabs — opens CreateDeckPage as a route
        floatingActionButton: _currentIndex == 1
            ? FloatingActionButton(
                heroTag: 'dashboard-fab',
                onPressed: _openCreateDeck,
                backgroundColor: const Color(0xFFD78989),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(60),
                ),
                foregroundColor: Colors.white,
                tooltip: 'Create deck',
                child: const Icon(Icons.add_rounded),
              )
            : null,
        bottomNavigationBar: DashboardBottomNav(
          currentIndex: _currentIndex,
          onTap: _switchTab,
        ),
      ),
    );
  }
}
