import 'package:emoria_anki_like/features/dashboard/presentation/widgets/section_header.dart';
import 'package:emoria_anki_like/features/dashboard/presentation/widgets/study_hero.dart';
import 'package:emoria_anki_like/features/dashboard/presentation/widgets/today_summary.dart';
import 'package:emoria_anki_like/features/dashboard/presentation/widgets/user_greeting.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/entities/deck_entity.dart';
import 'package:emoria_anki_like/features/decks_working_folder/presentation/bloc/deck_bloc.dart';
import 'package:emoria_anki_like/features/decks_working_folder/presentation/pages/deck_detail_page.dart';
import 'package:emoria_anki_like/features/decks_working_folder/presentation/pages/deck_list_page.dart';
import 'package:emoria_anki_like/features/decks_working_folder/presentation/widgets/deck_entity_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Home tab content — no Scaffold, no FAB, no own data loading.
/// DashboardPage owns the initial DeckGetDecks call.
class DashboardHomePage extends StatelessWidget {
  const DashboardHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: CustomScrollView(
        key: const ValueKey('dashboard-home'),
        slivers: [
          // ── Rounded pink greeting header ─────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: _GreetingHeader(),
            ),
          ),

          // ── Content ──────────────────────────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 8),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Ready for a quick review?',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontFamily: 'Comfortaa',
                          color: const Color(0xFF9E9693),
                        ),
                  ),
                  const SizedBox(height: 18),
                  const StudyHero(),
                  const SizedBox(height: 20),
                  const TodaySummary(),
                  const SizedBox(height: 24),
                  SectionHeader(
                    title: 'Your decks',
                    actionLabel: 'View all',
                    onActionPressed: () => _pushDeckList(context),
                  ),
                ],
              ),
            ),
          ),

          // ── Deck preview (up to 3) ────────────────────────────────────
          BlocBuilder<DeckBloc, DeckState>(
            builder: (context, state) {
              if (state is DeckLoading || state is DeckInitial) {
                return const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 32),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                );
              }

              if (state is DeckLoaded) {
                if (state.decks.isEmpty) {
                  return SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                      child: _EmptyDeckHint(
                        onTap: () => _pushDeckList(context),
                      ),
                    ),
                  );
                }

                final preview = state.decks.take(3).toList();
                return SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                  sliver: SliverList.separated(
                    itemCount: preview.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) => DeckEntityCard(
                      deck: preview[index],
                      onTap: () => _openDetail(context, preview[index]),
                    ),
                  ),
                );
              }

              if (state is DeckError) {
                return SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
                    child: Text(
                      state.message,
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: Colors.red),
                    ),
                  ),
                );
              }

              return const SliverToBoxAdapter(child: SizedBox.shrink());
            },
          ),
        ],
      ),
    );
  }

  void _pushDeckList(BuildContext context) {
    final bloc = context.read<DeckBloc>();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: bloc,
          child: const DeckListPage(),
        ),
      ),
    ).then((_) => bloc.add(DeckGetDecks(parentDeckID: null)));
  }

  void _openDetail(BuildContext context, DeckEntity deck) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: context.read<DeckBloc>(),
          child: DeckDetailPage(deck: deck),
        ),
      ),
    );
  }
}

// ── Rounded pink greeting header ─────────────────────────────────────────────

class _GreetingHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 18, 12, 18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFE9C6DD), // soft pink
            Color(0xFFD78989), // salmon
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFD78989).withValues(alpha: .25),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Expanded(child: UserGreeting()),
          const SizedBox(width: 8),
          // Frosted notification button
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: .30),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.notifications_none_rounded,
                color: Colors.white,
                size: 20,
              ),
              tooltip: 'Notifications',
              padding: EdgeInsets.zero,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Empty hint ────────────────────────────────────────────────────────────────

class _EmptyDeckHint extends StatelessWidget {
  const _EmptyDeckHint({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: const Color(0xFFE9C6DD).withValues(alpha: .60),
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFD78989).withValues(alpha: .08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFE9C6DD).withValues(alpha: .35),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.add_circle_outline_rounded,
                color: Color(0xFFD78989),
                size: 24,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'No decks yet',
                    style: TextStyle(
                      fontFamily: 'Comfortaa',
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                      color: Color(0xFF202124),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Tap to go to your deck library',
                    style: TextStyle(
                      fontFamily: 'Comfortaa',
                      fontSize: 12,
                      color: const Color(0xFF202124).withValues(alpha: .50),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded,
                color: Color(0xFFD78989)),
          ],
        ),
      ),
    );
  }
}
