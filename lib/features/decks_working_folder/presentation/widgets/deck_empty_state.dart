import 'package:emoria_anki_like/features/decks_working_folder/presentation/widgets/deck_skeleton_card.dart';
import 'package:flutter/material.dart';

class DeckEmptyState extends StatelessWidget {
  const DeckEmptyState({super.key, required this.onCreateTap});

  final VoidCallback onCreateTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ── Faded skeleton cards ──────────────────────────────────────
          Stack(
            children: [
              // Skeleton list — faded out
              Opacity(
                opacity: 0.45,
                child: const DeckSkeletonList(count: 4),
              ),

              // Frosted overlay + CTA centred over the skeletons
              Positioned.fill(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 28, vertical: 28),
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: .88),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: .06),
                            blurRadius: 16,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              color: const Color(0xFFE9C6DD)
                                  .withValues(alpha: .40),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.style_outlined,
                              size: 32,
                              color: Color(0xFFD78989),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No decks yet',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontFamily: 'Comfortaa',
                                  fontWeight: FontWeight.w700,
                                  color: const Color(0xFF202124),
                                ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Create your first deck and start\nbuilding your memory.',
                            textAlign: TextAlign.center,
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: const Color(0xFF6D6A66),
                                      height: 1.5,
                                    ),
                          ),
                          const SizedBox(height: 20),
                          FilledButton.icon(
                            onPressed: onCreateTap,
                            icon: const Icon(Icons.add_rounded, size: 18),
                            label: const Text('Create a deck'),
                            style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xFFD78989),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 24, vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(99),
                              ),
                              textStyle: const TextStyle(
                                fontFamily: 'Comfortaa',
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
