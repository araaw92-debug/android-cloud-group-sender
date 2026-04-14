import 'package:autoreply/data/models/contact_group_model.dart';
import 'package:flutter/foundation.dart';

class ContactStorage extends ChangeNotifier {
  static final ContactStorage _instance = ContactStorage._internal();

  factory ContactStorage() {
    return _instance;
  }

  ContactStorage._internal();

  final List<ContactGroupModel> _groups = [];

  List<ContactGroupModel> get groups => List.unmodifiable(_groups);

  void addGroup(ContactGroupModel group) {
    _groups.add(group);
    notifyListeners();
  }

  void removeGroup(String id) {
    _groups.removeWhere((g) => g.id == id);
    notifyListeners();
  }
}
