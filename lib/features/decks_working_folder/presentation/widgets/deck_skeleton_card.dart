import 'package:flutter/material.dart';

/// A shimmer skeleton that matches the shape of [DeckEntityCard].
/// Render a few of these while decks are loading, or as the empty state.
class DeckSkeletonCard extends StatefulWidget {
  const DeckSkeletonCard({super.key});

  @override
  State<DeckSkeletonCard> createState() => _DeckSkeletonCardState();
}

class _DeckSkeletonCardState extends State<DeckSkeletonCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);

    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (context, _) {
        final shimmerColor = Color.lerp(
          const Color(0xFFE0D8D8),
          const Color(0xFFF5F0F0),
          _anim.value,
        )!;
        final highlightColor = Color.lerp(
          const Color(0xFFEDE6E6),
          const Color(0xFFFAF7F7),
          _anim.value,
        )!;

        return Container(
          height: 88,
          decoration: BoxDecoration(
            color: shimmerColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              // ── Ring placeholder ──────────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: highlightColor,
                  ),
                ),
              ),

              // ── Text placeholders ─────────────────────────────────────
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title bar
                    Container(
                      height: 16,
                      width: 120,
                      decoration: BoxDecoration(
                        color: highlightColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Subtitle bar
                    Container(
                      height: 12,
                      width: 72,
                      decoration: BoxDecoration(
                        color: highlightColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 16),
            ],
          ),
        );
      },
    );
  }
}

/// Renders [count] skeleton cards stacked vertically with spacing.
/// Drop this in place of a list while data is loading.
class DeckSkeletonList extends StatelessWidget {
  const DeckSkeletonList({super.key, this.count = 4});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        count,
        (i) => Padding(
          padding: EdgeInsets.only(bottom: i < count - 1 ? 12 : 0),
          child: const DeckSkeletonCard(),
        ),
      ),
    );
  }
}
