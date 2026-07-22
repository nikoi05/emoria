import 'package:emoria_anki_like/config/routes/app_routes.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/entities/deck_entity.dart';
import 'package:emoria_anki_like/features/decks_working_folder/presentation/bloc/deck_bloc.dart';
import 'package:emoria_anki_like/features/decks_working_folder/presentation/pages/deck_detail_page.dart';
import 'package:emoria_anki_like/features/decks_working_folder/presentation/widgets/deck_empty_state.dart';
import 'package:emoria_anki_like/features/decks_working_folder/presentation/widgets/deck_entity_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DeckListPage extends StatefulWidget {
  /// Pass a [parentDeckId] to show sub-decks; leave null for top-level decks.
  const DeckListPage({super.key, this.parentDeckId});

  final String? parentDeckId;

  @override
  State<DeckListPage> createState() => _DeckListPageState();
}

class _DeckListPageState extends State<DeckListPage> {
  List<DeckEntity>? _visibleDecks;

  @override
  void initState() {
    super.initState();
    context.read<DeckBloc>().add(
      DeckGetDecks(parentDeckID: widget.parentDeckId),
    );
  }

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
    final title = widget.parentDeckId == null ? 'My Decks' : 'Sub-Decks';

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // ── Rounded pink header ──────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: _DeckPageHeader(
                  title: title,
                  onBack: () => Navigator.maybePop(context),
                ),
              ),
            ),

            // ── Body ──────────────────────────────────────────────────
            BlocConsumer<DeckBloc, DeckState>(
              listener: (context, state) {
                if (state is DeckLoaded) {
                  _visibleDecks = state.decks;
                }

                if (state is DeckDeleteSuccess) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(const SnackBar(content: Text('Deck deleted')));
                  context.read<DeckBloc>().add(
                    DeckGetDecks(parentDeckID: widget.parentDeckId),
                  );
                }
                if (state is DeckError) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.message)));
                }
              },
              builder: (context, state) {
                final visibleDecks = state is DeckLoaded
                    ? state.decks
                    : _visibleDecks;

                if (visibleDecks != null &&
                    (state is DeckLoading ||
                        state is DeckActionSuccess ||
                        state is DeckDeleteSuccess)) {
                  return _buildDeckList(visibleDecks);
                }

                if (state is DeckLoading || state is DeckInitial) {
                  return const SliverFillRemaining(
                    child: Center(child: CircularProgressIndicator()),
                  );
                }

                if (visibleDecks != null) {
                  return _buildDeckList(visibleDecks);
                }

                // DeckError — show retry
                return SliverFillRemaining(
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          size: 48,
                          color: Color(0xFFD78989),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          state is DeckError
                              ? state.message
                              : 'Something went wrong',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 20),
                        FilledButton.icon(
                          onPressed: () => context.read<DeckBloc>().add(
                            DeckGetDecks(parentDeckID: widget.parentDeckId),
                          ),
                          icon: const Icon(Icons.refresh_rounded),
                          label: const Text('Retry'),
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFFD78989),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),

      // ── FAB ──────────────────────────────────────────────────────────
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openCreateDeck(context),
        backgroundColor: const Color(0xFFD78989),
        foregroundColor: Colors.white,
        elevation: 4,
        child: const Icon(Icons.add_rounded),
      ),
    );
  }

  Widget _buildDeckList(List<DeckEntity> decks) {
    if (decks.isEmpty) {
      return SliverFillRemaining(
        child: DeckEmptyState(onCreateTap: () => _openCreateDeck(context)),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      sliver: SliverList.separated(
        itemCount: decks.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final deck = decks[index];
          return DeckEntityCard(
            deck: deck,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BlocProvider.value(
                  value: context.read<DeckBloc>(),
                  child: DeckDetailPage(deck: deck),
                ),
              ),
            ),
            onDelete: () => _confirmDelete(context, deck),
          );
        },
      ),
    );
  }

  void _openCreateDeck(BuildContext context) {
    final bloc = context.read<DeckBloc>();
    Navigator.pushNamed(context, AppRoutes.createDeck).then((result) {
      if (mounted && result == true) {
        bloc.add(DeckGetDecks(parentDeckID: widget.parentDeckId));
      }
    });
  }
}

// ── Rounded pink page header ─────────────────────────────────────────────────

class _DeckPageHeader extends StatelessWidget {
  const _DeckPageHeader({required this.title, required this.onBack});

  final String title;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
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
        children: [
          // Back button
          IconButton(
            onPressed: onBack,
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Colors.white,
              size: 20,
            ),
            padding: const EdgeInsets.only(left: 8),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontFamily: 'Comfortaa',
                fontWeight: FontWeight.w700,
                fontSize: 22,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
