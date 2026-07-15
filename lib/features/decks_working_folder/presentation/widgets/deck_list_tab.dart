import 'package:emoria_anki_like/features/dashboard/presentation/widgets/create_tab_notification.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/entities/deck_entity.dart';
import 'package:emoria_anki_like/features/decks_working_folder/presentation/bloc/deck_bloc.dart';
import 'package:emoria_anki_like/features/decks_working_folder/presentation/pages/deck_detail_page.dart';
import 'package:emoria_anki_like/features/decks_working_folder/presentation/pages/deck_list_page.dart';
import 'package:emoria_anki_like/features/decks_working_folder/presentation/widgets/deck_empty_state.dart';
import 'package:emoria_anki_like/features/decks_working_folder/presentation/widgets/deck_entity_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Tab-safe deck list — no Scaffold, no AppBar, no FAB.
/// Placed directly inside DashboardPage's IndexedStack.
/// FAB and initial data load are owned by DashboardPage.
class DeckListTab extends StatelessWidget {
  const DeckListTab({super.key});

  void _confirmDelete(BuildContext context, DeckEntity deck) {
    showDialog<void>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Delete deck?'),
        content: Text(
          'Are you sure you want to delete "${deck.name}"? This cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.pop(dialogCtx);
              context.read<DeckBloc>().add(DeckDeleteDeck(id: deck.id));
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DeckBloc, DeckState>(
      listener: (context, state) {
        if (state is DeckDeleteSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Deck deleted')),
          );
          context.read<DeckBloc>().add(DeckGetDecks(parentDeckID: null));
        }
        if (state is DeckError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      builder: (context, state) {
        if (state is DeckLoading || state is DeckInitial) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is DeckLoaded) {
          if (state.decks.isEmpty) {
            return DeckEmptyState(
              onCreateTap: () =>
                  const CreateTabNotification().dispatch(context),
            );
          }

          return CustomScrollView(
            key: const ValueKey('deck-list-tab'),
            slivers: [
              // ── Rounded pink "My Decks" header ───────────────────────
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  child: _MyDecksHeader(
                    onFullViewTap: () => _pushFullList(context),
                  ),
                ),
              ),

              // ── Deck cards ────────────────────────────────────────────
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                sliver: SliverList.separated(
                  itemCount: state.decks.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final deck = state.decks[index];
                    return DeckEntityCard(
                      deck: deck,
                      onTap: () => _openDetail(context, deck),
                      onDelete: () => _confirmDelete(context, deck),
                    );
                  },
                ),
              ),
            ],
          );
        }

        // Error state
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline,
                  size: 48, color: Color(0xFFD78989)),
              const SizedBox(height: 12),
              Text(
                state is DeckError ? state.message : 'Something went wrong',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: () => context
                    .read<DeckBloc>()
                    .add(DeckGetDecks(parentDeckID: null)),
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Retry'),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFD78989),
                ),
              ),
            ],
          ),
        );
      },
    );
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

  void _pushFullList(BuildContext context) {
    final bloc = context.read<DeckBloc>();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: bloc,
          child: const DeckListPage(),
        ),
      ),
    ).then((_) {
      bloc.add(DeckGetDecks(parentDeckID: null));
    });
  }
}

// ── Rounded pink "My Decks" header ───────────────────────────────────────────

class _MyDecksHeader extends StatelessWidget {
  const _MyDecksHeader({required this.onFullViewTap});

  final VoidCallback onFullViewTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
      decoration: BoxDecoration(
        color: const Color(0xFFD78989),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFD78989).withValues(alpha: .30),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'My Decks',
            style: TextStyle(
              fontFamily: 'Comfortaa',
              fontWeight: FontWeight.w700,
              fontSize: 22,
              color: Colors.white,
            ),
          ),
          GestureDetector(
            onTap: onFullViewTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: .25),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.open_in_full_rounded,
                      size: 14, color: Colors.white),
                  SizedBox(width: 4),
                  Text(
                    'Full view',
                    style: TextStyle(
                      fontFamily: 'Comfortaa',
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
