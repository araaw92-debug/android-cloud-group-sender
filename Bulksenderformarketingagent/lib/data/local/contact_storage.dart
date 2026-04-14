import 'dart:convert';

import 'package:autoreply/data/models/contact_group_model.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ContactStorage extends ChangeNotifier {
  static const String _storageKey = 'contact_groups_v1';
  static final ContactStorage _instance = ContactStorage._internal();

  factory ContactStorage() {
    return _instance;
  }

  ContactStorage._internal();

  final List<ContactGroupModel> _groups = [];
  bool _isLoaded = false;

  List<ContactGroupModel> get groups => List.unmodifiable(_groups);
  bool get isLoaded => _isLoaded;

  Future<void> load() async {
    if (_isLoaded) return;

    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw != null && raw.isNotEmpty) {
      final decoded = jsonDecode(raw) as List<dynamic>;
      _groups
        ..clear()
        ..addAll(
          decoded
              .whereType<Map>()
              .map((item) => ContactGroupModel.fromJson(Map<String, dynamic>.from(item))),
        );
    }

    _isLoaded = true;
    notifyListeners();
  }

  void addGroup(ContactGroupModel group) {
    final existingIndex = _groups.indexWhere(
      (g) => g.id == group.id || (g.name == group.name && g.source == group.source),
    );
    if (existingIndex >= 0) {
      _groups[existingIndex] = group;
    } else {
      _groups.add(group);
    }
    _save();
    notifyListeners();
  }

  void removeGroup(String id) {
    _groups.removeWhere((g) => g.id == id);
    _save();
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _storageKey,
      jsonEncode(_groups.map((group) => group.toJson()).toList()),
    );
  }
}
