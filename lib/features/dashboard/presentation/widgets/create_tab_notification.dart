import 'package:flutter/widgets.dart';

/// Dispatched by [DeckListTab] when the user taps "Create a deck"
/// from the empty state. [DashboardPage] listens and switches to the
/// Create tab (index 2).
class CreateTabNotification extends Notification {
  const CreateTabNotification();
}
