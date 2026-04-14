import 'package:autoreply/data/models/button_template_model.dart';
import 'package:flutter/foundation.dart';

class TemplateStorage extends ChangeNotifier {
  static final TemplateStorage _instance = TemplateStorage._internal();

  factory TemplateStorage() {
    return _instance;
  }

  TemplateStorage._internal();

  final List<ButtonTemplateModel> _templates = [];

  List<ButtonTemplateModel> get templates => List.unmodifiable(_templates);

  void addTemplate(ButtonTemplateModel template) {
    _templates.add(template);
    notifyListeners();
  }

  void removeTemplate(String id) {
    _templates.removeWhere((t) => t.id == id);
    notifyListeners();
  }
}
