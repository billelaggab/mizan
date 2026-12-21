import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../domain/bill_history_entry.dart';
import '../domain/bill_input.dart';

/// Keeps the most recent bill estimates in local storage.
///
/// Entries are stored newest first in [SharedPreferences] under
/// [storageKey]; corrupt entries are skipped on load rather than failing the
/// whole history.
class HistoryController extends ChangeNotifier {
  factory HistoryController({
    SharedPreferences? preferences,
    DateTime Function()? clock,
  }) => HistoryController._(preferences, clock ?? DateTime.now);

  HistoryController._(this._preferences, this._clock) {
    _entries = _load();
  }

  /// Key used to persist the history list.
  static const String storageKey = 'calculator.history';

  /// Maximum number of entries kept; older entries are dropped.
  static const int maxEntries = 50;

  final SharedPreferences? _preferences;
  final DateTime Function() _clock;
  late final List<BillHistoryEntry> _entries;

  /// Saved entries, newest first.
  List<BillHistoryEntry> get entries =>
      List<BillHistoryEntry>.unmodifiable(_entries);

  bool get isEmpty => _entries.isEmpty;

  /// Adds a new estimate at the top of the history and persists the list.
  Future<void> add(BillInput input, {DateTime? createdAt}) async {
    final DateTime when = (createdAt ?? _clock()).toUtc();
    final BillHistoryEntry entry = BillHistoryEntry(
      id: _newId(when),
      createdAt: when,
      input: input,
    );
    _entries.insert(0, entry);
    if (_entries.length > maxEntries) {
      _entries.removeRange(maxEntries, _entries.length);
    }
    notifyListeners();
    await _persist();
  }

  /// Removes the entry with [id], if present.
  Future<void> remove(String id) async {
    final int index = _entries.indexWhere(
      (BillHistoryEntry entry) => entry.id == id,
    );
    if (index < 0) {
      return;
    }
    _entries.removeAt(index);
    notifyListeners();
    await _persist();
  }

  /// Removes every saved entry.
  Future<void> clear() async {
    if (_entries.isEmpty) {
      return;
    }
    _entries.clear();
    notifyListeners();
    await _persist();
  }

  String _newId(DateTime createdAt) {
    final String base = createdAt.microsecondsSinceEpoch.toString();
    String id = base;
    int suffix = 1;
    while (_entries.any((BillHistoryEntry entry) => entry.id == id)) {
      id = '$base-${suffix++}';
    }
    return id;
  }

  List<BillHistoryEntry> _load() {
    final List<String>? raw = _preferences?.getStringList(storageKey);
    if (raw == null) {
      return <BillHistoryEntry>[];
    }
    final List<BillHistoryEntry> loaded = <BillHistoryEntry>[];
    for (final String item in raw) {
      if (loaded.length >= maxEntries) {
        break;
      }
      try {
        final Object? decoded = jsonDecode(item);
        if (decoded is Map<String, dynamic>) {
          loaded.add(BillHistoryEntry.fromJson(decoded));
        }
      } catch (_) {
        // Corrupt or outdated entry: skip it instead of losing the history.
      }
    }
    return loaded;
  }

  Future<void> _persist() async {
    final SharedPreferences? preferences = _preferences;
    if (preferences == null) {
      return;
    }
    final List<String> encoded = <String>[
      for (final BillHistoryEntry entry in _entries) jsonEncode(entry.toJson()),
    ];
    await preferences.setStringList(storageKey, encoded);
  }
}
