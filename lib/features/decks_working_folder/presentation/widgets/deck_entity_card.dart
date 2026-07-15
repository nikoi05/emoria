import 'dart:math' as math;

import 'package:emoria_anki_like/core/util/color_mapper.dart';
import 'package:emoria_anki_like/features/decks_working_folder/domain/entities/deck_entity.dart';
import 'package:flutter/material.dart';

class DeckEntityCard extends StatelessWidget {
  const DeckEntityCard({
    super.key,
    required this.deck,
    required this.onTap,
    this.onDelete,
    // Progress is 0.0–1.0. Pass null to use placeholder.
    this.progress,
  });

  final DeckEntity deck;
  final VoidCallback onTap;
  final VoidCallback? onDelete;
  final double? progress;

  static Color _safeColor(String hex) {
    try {
      return ColorMapper.fromHex(hex);
    } catch (_) {
      return const Color(0xFFD78989);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bg = _safeColor(deck.backgroundColor);
    final totalCards = deck.newCardsPerDay + deck.reviewsPerDay;
    final pct = progress ?? 0.48; // placeholder until study data is wired

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: bg.withValues(alpha: .35),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            // ── Progress ring ──────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: _ProgressRing(
                progress: pct,
                size: 82,
                strokeWidth: 6,
                trackColor: Colors.black.withValues(alpha: .25),
                progressColor: const Color(0xFFE05070),
                textColor: Colors.white,
              ),
            ),

            // ── Text ──────────────────────────────────────────────────
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    deck.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: 'Comfortaa',
                      fontWeight: FontWeight.w700,
                      fontSize: 24,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '$totalCards cards',
                    style: TextStyle(
                      fontFamily: 'Comfortaa',
                      fontWeight: FontWeight.w400,
                      fontSize: 15,
                      color: Colors.white.withValues(alpha: .85),
                    ),
                  ),
                ],
              ),
            ),

            // ── Long-press delete hint (hidden overflow menu) ─────────
            if (onDelete != null)
              _LongPressDeleteRegion(
                onDelete: onDelete!,
                child: const SizedBox(width: 16),
              )
            else
              const SizedBox(width: 16),
          ],
        ),
      ),
    );
  }
}

/// Wraps a child with an invisible long-press that triggers delete via dialog.
/// This keeps the card surface clean (no visible icon) while still allowing
/// deletion through a long-press gesture.
class _LongPressDeleteRegion extends StatelessWidget {
  const _LongPressDeleteRegion({
    required this.onDelete,
    required this.child,
  });

  final VoidCallback onDelete;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: onDelete,
      child: child,
    );
  }
}

// ── Progress ring ────────────────────────────────────────────────────────────

class _ProgressRing extends StatelessWidget {
  const _ProgressRing({
    required this.progress,
    required this.size,
    required this.strokeWidth,
    required this.trackColor,
    required this.progressColor,
    required this.textColor,
  });

  final double progress; // 0.0 – 1.0
  final double size;
  final double strokeWidth;
  final Color trackColor;
  final Color progressColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _RingPainter(
          progress: progress,
          strokeWidth: strokeWidth,
          trackColor: trackColor,
          progressColor: progressColor,
        ),
        child: Center(
          child: Text(
            '${(progress * 100).round()}%',
            style: TextStyle(
              fontFamily: 'Comfortaa',
              fontWeight: FontWeight.w700,
              fontSize: size * 0.22,
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter({
    required this.progress,
    required this.strokeWidth,
    required this.trackColor,
    required this.progressColor,
  });

  final double progress;
  final double strokeWidth;
  final Color trackColor;
  final Color progressColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final progressPaint = Paint()
      ..color = progressColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // Track (full circle)
    canvas.drawCircle(center, radius, trackPaint);

    // Progress arc — starts from top (-π/2)
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.progress != progress ||
      old.trackColor != trackColor ||
      old.progressColor != progressColor;
}
