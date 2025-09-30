// lib/core/presentation/models/filter_option.dart
import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';

class FilterOption<T> extends Equatable {
  final T value;
  final String label;
  final bool selected;
  final Color? color; // optional for category color swatch
  final int count; // optional count to display
  final bool isColor; // if true, render as color swatch with label

  const FilterOption({
    required this.value,
    required this.label,
    this.selected = false,
    this.color,
    this.count = 0,
    this.isColor = false,
  });

  FilterOption<T> copyWith({bool? selected, int? count, Color? color}) {
    return FilterOption<T>(
      value: value,
      label: label,
      selected: selected ?? this.selected,
      color: color ?? this.color,
      count: count ?? this.count,
      isColor: isColor,
    );
  }

  @override
  List<Object?> get props => [value, label, selected, color, count, isColor];
}
