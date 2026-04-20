import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

class Helpers {
  static const Uuid _uuid = Uuid();

  static String generateId() => _uuid.v4();

  static void showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}