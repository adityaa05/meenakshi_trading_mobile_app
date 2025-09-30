import 'dart:convert';

import 'package:equatable/equatable.dart';

class MaterialData extends Equatable {
  final int? materialId;
  final String? name;

  const MaterialData({this.materialId, this.name});

  factory MaterialData.fromMap(Map<String, dynamic> data) => MaterialData(
    materialId: data['material_id'] as int?,
    name: data['name'] as String?,
  );

  Map<String, dynamic> toMap() => {'material_id': materialId, 'name': name};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [MaterialData].
  factory MaterialData.fromJson(String data) {
    return MaterialData.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [MaterialData] to a JSON string.
  String toJson() => json.encode(toMap());

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [materialId, name];
}
