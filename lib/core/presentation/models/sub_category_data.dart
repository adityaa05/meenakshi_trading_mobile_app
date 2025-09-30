import 'dart:convert';

import 'package:equatable/equatable.dart';

class SubCategoryData extends Equatable {
  final int? id;
  final String? name;
  final int? fkCategoryId;

  const SubCategoryData({this.id, this.name, this.fkCategoryId});

  factory SubCategoryData.fromMap(Map<String, dynamic> data) {
    return SubCategoryData(
      id: data['id'] as int?,
      name: data['name'] as String?,
      fkCategoryId: data['fk_category_id'] as int?,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'fk_category_id': fkCategoryId,
  };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [SubCategoryData].
  factory SubCategoryData.fromJson(String data) {
    return SubCategoryData.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [SubCategoryData] to a JSON string.
  String toJson() => json.encode(toMap());

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [id, name, fkCategoryId];
}
