import 'package:flutter/material.dart';

class TemplateProvider extends ChangeNotifier {
  String _selectedTemplate = "classic";

  String get selectedTemplate => _selectedTemplate;

  void setTemplate(String template) {
    _selectedTemplate = template;
    notifyListeners();
  }
}