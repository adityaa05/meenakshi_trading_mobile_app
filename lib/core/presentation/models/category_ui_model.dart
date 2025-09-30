import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';

class CategoryUIModel extends Equatable {
  final int? id;
  final String name;
  final String imageUrl;
  final Color color;

  const CategoryUIModel({
    this.id,
    required this.name,
    required this.color,
    required this.imageUrl,
  });

  @override
  List<Object?> get props => [id, name, color, imageUrl];
}
