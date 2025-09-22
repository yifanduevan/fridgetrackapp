import 'package:flutter/foundation.dart';

import '../models/fridge_item.dart';

/// Thin abstraction over the eventual notification scheduling engine.
///
/// At this stage it simply logs actions, but keeping the logic behind a
/// service makes it easy to swap in local notifications or cloud messaging
/// later without touching UI or provider layers.
class ExpiryNotificationService {
  const ExpiryNotificationService();

  Future<void> scheduleReminder(FridgeItem item) async {
    debugPrint('Scheduling reminder for ${item.name} (${item.id}) on ${item.expiryDate}');
  }

  Future<void> cancelReminder(String itemId) async {
    debugPrint('Cancelling reminder for $itemId');
  }
}
