// models/reading_model.dart
import 'package:flutter/material.dart';

class ReadingModel {
  final String label;
  final String value;
  final String unit;
  final IconData icon;
  final Color color;

  ReadingModel({
    required this.label,
    required this.value,
    required this.unit,
    required this.icon,
    required this.color,
  });
}
