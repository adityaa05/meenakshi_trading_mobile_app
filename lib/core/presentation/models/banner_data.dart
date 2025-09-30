import 'dart:convert';

import 'package:equatable/equatable.dart';

import '../../../configs/app_configs.dart';

class BannerData extends Equatable {
  final int? bannerId;
  final String? bannerName;
  final String? bannerImage;
  final String? bannerUrl;
  final int? fkBrandId;
  final String? brandName;

  const BannerData({
    this.bannerId,
    this.bannerName,
    this.bannerImage,
    this.bannerUrl,
    this.fkBrandId,
    this.brandName,
  });

  String get imageUrl {
    if (bannerImage != null && bannerImage!.isNotEmpty) {
      return "${AppConfigs.assetBaseUrl}/$bannerImage";
    } else {
      return "";
    }
  }

  factory BannerData.fromMap(Map<String, dynamic> data) => BannerData(
    bannerId: data['banner_id'] as int?,
    bannerName: data['banner_name'] as String?,
    bannerImage: data['banner_image'] as String?,
    bannerUrl: data['banner_url'] as String?,
    fkBrandId: data['fk_brand_id'] as int?,
    brandName: data['brand_name'] as String?,
  );

  Map<String, dynamic> toMap() => {
    'banner_id': bannerId,
    'banner_name': bannerName,
    'banner_image': bannerImage,
    'banner_url': bannerUrl,
    'fk_brand_id': fkBrandId,
    'brand_name': brandName,
  };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [BannerData].
  factory BannerData.fromJson(String data) {
    return BannerData.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [BannerData] to a JSON string.
  String toJson() => json.encode(toMap());

  @override
  bool get stringify => true;

  @override
  List<Object?> get props {
    return [bannerId, bannerName, bannerImage, bannerUrl, fkBrandId, brandName];
  }
}
