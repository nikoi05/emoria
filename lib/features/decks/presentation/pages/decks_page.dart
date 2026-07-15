import 'package:emoria_anki_like/features/decks/presentation/models/deck_preview.dart';
import 'package:emoria_anki_like/features/decks/presentation/widgets/deck_card.dart';
import 'package:flutter/material.dart';

class DecksPage extends StatelessWidget {
  const DecksPage({super.key, required this.decks});

  final List<DeckPreview> decks;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      key: const ValueKey('dashboard-decks'),
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
      itemCount: decks.length + 1,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        if (index == 0) {
          return Text(
            'Deck library',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontFamily: 'Comfortaa',
              fontWeight: FontWeight.w700,
            ),
          );
        }

        return DeckCard(deck: decks[index - 1]);
      },
    );
  }
}
