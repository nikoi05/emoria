import 'package:flutter/material.dart';

class DeckPreview {
  const DeckPreview({
    required this.title,
    required this.subtitle,
    required this.dueCards,
    required this.totalCards,
    required this.progress,
    required this.accentColor,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final int dueCards;
  final int totalCards;
  final double progress;
  final Color accentColor;
  final IconData icon;
}
