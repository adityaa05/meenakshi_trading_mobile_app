import 'dart:convert';

import 'package:equatable/equatable.dart';

class BrandData extends Equatable {
  final int? brandId;
  final String? name;

  const BrandData({this.brandId, this.name});

  factory BrandData.fromMap(Map<String, dynamic> data) => BrandData(
    brandId: data['brand_id'] as int?,
    name: data['name'] as String?,
  );

  Map<String, dynamic> toMap() => {'brand_id': brandId, 'name': name};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [BrandData].
  factory BrandData.fromJson(String data) {
    return BrandData.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [BrandData] to a JSON string.
  String toJson() => json.encode(toMap());

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [brandId, name];
}
