import 'package:flutter/foundation.dart';

/// Immutable representation of a single fridge item tracked by the app.
@immutable
class FridgeItem {
  const FridgeItem({
    required this.id,
    required this.name,
    required this.expiryDate,
    required this.addedAt,
    this.imagePath,
    this.quantity,
    this.notes,
    this.remindBefore,
  });

  /// Unique identifier, typically generated when the item is created.
  final String id;

  /// Human-friendly item name, e.g. "Milk".
  final String name;

  /// The date the item should be consumed or discarded by.
  final DateTime expiryDate;

  /// When the item was registered in the app.
  final DateTime addedAt;

  /// Optional file path or URL for a custom photo; fall back to a default asset when null.
  final String? imagePath;

  /// Optional quantity metadata (e.g. number of bottles, weight in grams).
  final double? quantity;

  /// Optional free-form notes supplied by the user.
  final String? notes;

  /// Duration before expiry when the user prefers to be reminded.
  final Duration? remindBefore;

  /// True when the item has already passed its expiry date.
  bool get isExpired => DateTime.now().isAfter(expiryDate);

  /// True when the item expires within [remindBefore] (default 2 days).
  bool get isExpiringSoon {
    final reminderWindow = remindBefore ?? const Duration(days: 2);
    final now = DateTime.now();
    return expiryDate.isAfter(now) && expiryDate.isBefore(now.add(reminderWindow));
  }

  FridgeItem copyWith({
    String? id,
    String? name,
    DateTime? expiryDate,
    DateTime? addedAt,
    String? imagePath,
    double? quantity,
    String? notes,
    Duration? remindBefore,
  }) {
    return FridgeItem(
      id: id ?? this.id,
      name: name ?? this.name,
      expiryDate: expiryDate ?? this.expiryDate,
      addedAt: addedAt ?? this.addedAt,
      imagePath: imagePath ?? this.imagePath,
      quantity: quantity ?? this.quantity,
      notes: notes ?? this.notes,
      remindBefore: remindBefore ?? this.remindBefore,
    );
  }
}
