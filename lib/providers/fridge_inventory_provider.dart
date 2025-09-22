import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';

import '../models/fridge_item.dart';
import '../services/expiry_notification_service.dart';

/// Provider-powered inventory manager that stores the active fridge items,
/// exposes computed groupings, and notifies listeners on mutations.
class FridgeInventoryProvider extends ChangeNotifier {
  FridgeInventoryProvider({
    DateTime Function()? clock,
    ExpiryNotificationService? notificationService,
  })  : _clock = clock ?? DateTime.now,
        _notificationService = notificationService ?? const ExpiryNotificationService() {
    _seedDemoData();
  }

  final DateTime Function() _clock;
  final ExpiryNotificationService _notificationService;
  final List<FridgeItem> _items = [];

  List<FridgeItem> get items => List.unmodifiable(_items);

  /// Items already past their expiry date, sorted by oldest first.
  List<FridgeItem> get expiredItems {
    final now = _clock();
    final expired = _items.where((item) => item.expiryDate.isBefore(now)).toList()
      ..sort((a, b) => a.expiryDate.compareTo(b.expiryDate));
    return expired;
  }

  /// Items that are within their reminder window but not yet expired.
  List<FridgeItem> get expiringSoonItems {
    final now = _clock();
    final soon = _items
        .where((item) => item.expiryDate.isAfter(now) && item.isExpiringSoon)
        .toList()
      ..sort((a, b) => a.expiryDate.compareTo(b.expiryDate));
    return soon;
  }

  int get totalItems => _items.length;

  FridgeItem? getById(String id) {
    try {
      return _items.firstWhere((item) => item.id == id);
    } catch (_) {
      return null;
    }
  }

  FridgeItem addItem({
    required String name,
    required DateTime expiryDate,
    String? imagePath,
    double? quantity,
    String? notes,
    Duration? remindBefore,
    DateTime? addedAt,
  }) {
    final item = FridgeItem(
      id: _generateId(),
      name: name,
      expiryDate: expiryDate,
      addedAt: addedAt ?? _clock(),
      imagePath: imagePath,
      quantity: quantity,
      notes: notes,
      remindBefore: remindBefore,
    );
    _items.add(item);
    notifyListeners();
    unawaited(_notificationService.scheduleReminder(item));
    return item;
  }

  void addOrReplace(FridgeItem item) {
    final index = _items.indexWhere((element) => element.id == item.id);
    if (index == -1) {
      _items.add(item);
    } else {
      _items[index] = item;
    }
    notifyListeners();
    unawaited(_notificationService.scheduleReminder(item));
  }

  bool updateItem(String id, FridgeItem Function(FridgeItem current) builder) {
    final index = _items.indexWhere((element) => element.id == id);
    if (index == -1) return false;
    final updated = builder(_items[index]);
    _items[index] = updated;
    notifyListeners();
    unawaited(_notificationService.scheduleReminder(updated));
    return true;
  }

  bool removeById(String id) {
    final index = _items.indexWhere((element) => element.id == id);
    if (index == -1) return false;
    final removed = _items.removeAt(index);
    notifyListeners();
    unawaited(_notificationService.cancelReminder(removed.id));
    return true;
  }

  void replaceFromSnapshot(List<FridgeItem> snapshot) {
    _items
      ..clear()
      ..addAll(snapshot);
    notifyListeners();
    for (final item in snapshot) {
      unawaited(_notificationService.scheduleReminder(item));
    }
  }

  void clear() {
    if (_items.isEmpty) return;
    final ids = _items.map((item) => item.id).toList(growable: false);
    _items.clear();
    notifyListeners();
    for (final id in ids) {
      unawaited(_notificationService.cancelReminder(id));
    }
  }

  String _generateId() {
    final random = Random();
    final randomPart = random.nextInt(1 << 32).toRadixString(16).padLeft(8, '0');
    final timestampPart = _clock().millisecondsSinceEpoch.toRadixString(16);
    return '${timestampPart}_$randomPart';
  }

  void _seedDemoData() {
    final now = _clock();
    if (_items.isNotEmpty) return;
    addItem(
      name: 'Fresh Strawberries',
      expiryDate: now.add(const Duration(days: 2)),
      notes: 'Great for smoothies',
    );
    addItem(
      name: 'Whole Milk',
      expiryDate: now.add(const Duration(days: 5)),
      quantity: 1,
    );
    addItem(
      name: 'Leftover Pasta',
      expiryDate: now.add(const Duration(days: 1)),
      remindBefore: const Duration(hours: 6),
    );
  }
}
