import 'dart:convert';

import 'package:equatable/equatable.dart';

import '../../../configs/app_configs.dart';

class CategoryData extends Equatable {
  final int? categoryId;
  final String? name;
  final String? categoryImage;

  const CategoryData({this.categoryId, this.name, this.categoryImage});

  String get getCategoryImage {
    if (categoryImage != null && categoryImage!.isNotEmpty) {
      return "${AppConfigs.assetBaseUrl}/$categoryImage";
    } else {
      return "";
    }
  }

  factory CategoryData.fromMap(Map<String, dynamic> data) => CategoryData(
    categoryId: data['category_id'] as int?,
    name: data['name'] as String?,
    categoryImage: data['category_image'] as String?,
  );

  Map<String, dynamic> toMap() => {
    'category_id': categoryId,
    'name': name,
    'category_image': categoryImage,
  };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [CategoryData].
  factory CategoryData.fromJson(String data) {
    return CategoryData.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [CategoryData] to a JSON string.
  String toJson() => json.encode(toMap());

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [categoryId, name, categoryImage];
}
