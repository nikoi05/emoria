import 'package:flutter/material.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    required this.actionLabel,
    required this.onActionPressed,
    this.dotColor = const Color(0xFFE9C6DD),
  });

  final String title;
  final String actionLabel;
  final VoidCallback onActionPressed;

  /// Accent dot colour – defaults to brand pink.
  final Color dotColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // ── Decorative dot ───────────────────────────────────────────
        Container(
          width: 10,
          height: 10,
          margin: const EdgeInsets.only(right: 8),
          decoration: BoxDecoration(
            gradient: RadialGradient(
              colors: [dotColor, dotColor.withValues(alpha: .4)],
            ),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: dotColor.withValues(alpha: .55),
                blurRadius: 6,
                spreadRadius: 1,
              ),
            ],
          ),
        ),

        // ── Title ────────────────────────────────────────────────────
        Expanded(
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontFamily: 'Comfortaa',
              fontWeight: FontWeight.w700,
              color: const Color(0xFF202124),
            ),
          ),
        ),

        // ── Action link ──────────────────────────────────────────────
        TextButton(
          onPressed: onActionPressed,
          style: TextButton.styleFrom(
            foregroundColor: const Color(0xFFD78989),
            textStyle: const TextStyle(fontWeight: FontWeight.w600),
            padding: const EdgeInsets.symmetric(horizontal: 8),
          ),
          child: Text(actionLabel),
        ),
      ],
    );
  }
}
