import 'dart:convert';

import 'package:equatable/equatable.dart';
import 'package:meenakshitrading/configs/app_configs.dart';

class ProductData extends Equatable {
  final int? productId;
  final String? title;
  final dynamic shortDescription;
  final int? brandId;
  final int? categoryId;
  final int? materialId;
  final String? price;
  final String? productTypeId;
  final String? sku;
  final dynamic size;
  final dynamic grade;
  final dynamic angle;
  final dynamic color;
  final dynamic finish;
  final dynamic diameter;
  final String? stockStatus;
  final int? availableQuantity;
  final int? minQuantity;
  final int? maxQuantity;
  final int? defaultQuantity;
  final dynamic warranty;
  final dynamic origin;
  final int? leadFree;
  final int? dzrCertified;
  final String? status;
  final dynamic createdBy;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? technicalSpecification;
  final String? premiumProduct;
  final String? bestSellingProduct;
  final String? featuredProduct;
  final dynamic weight;
  final String? discountPercentage;
  final String? brandName;
  final String? categoryName;
  final String? subCategoryName;
  final String? materialName;
  final List<dynamic>? images;
  final List<dynamic>? tags;
  final List<dynamic>? specifications;
  final String? barcodeUrl;

  const ProductData({
    this.productId,
    this.title,
    this.shortDescription,
    this.brandId,
    this.categoryId,
    this.materialId,
    this.price,
    this.productTypeId,
    this.sku,
    this.size,
    this.grade,
    this.angle,
    this.color,
    this.finish,
    this.diameter,
    this.stockStatus,
    this.availableQuantity,
    this.minQuantity,
    this.maxQuantity,
    this.defaultQuantity,
    this.warranty,
    this.origin,
    this.leadFree,
    this.dzrCertified,
    this.status,
    this.createdBy,
    this.createdAt,
    this.updatedAt,
    this.technicalSpecification,
    this.premiumProduct,
    this.bestSellingProduct,
    this.featuredProduct,
    this.weight,
    this.discountPercentage,
    this.brandName,
    this.categoryName,
    this.subCategoryName,
    this.materialName,
    this.images,
    this.tags,
    this.specifications,
    this.barcodeUrl,
  });

  String get getFirstImageUrl {
    if (images != null && images!.isNotEmpty) {
      return "${AppConfigs.assetBaseUrl}${images!.first}";
    } else {
      return "";
    }
  }

  factory ProductData.fromMap(Map<String, dynamic> data) {
    // Handle images flexibly
    List<String> images = [];
    if (data['images'] != null) {
      if (data['images'] is List) {
        final raw = data['images'] as List;

        if (raw.isNotEmpty && raw.first is String) {
          // Case: already a list of URLs
          images = raw.cast<String>();
        } else if (raw.isNotEmpty && raw.first is Map) {
          // Case: list of maps with "image_url"
          images = raw
              .map(
                (e) =>
                    (e as Map<String, dynamic>)['image_url']?.toString() ?? "",
              )
              .where((url) => url.isNotEmpty)
              .toList();
        }
      }
    }
    return ProductData(
      productId: data['product_id'] as int?,
      title: data['title'] as String?,
      shortDescription: data['short_description'] as dynamic,
      brandId: data['brand_id'] as int?,
      categoryId: data['category_id'] as int?,
      materialId: data['material_id'] as int?,
      price: data['price'] as String?,
      productTypeId: data['product_type_id'] as String?,
      sku: data['sku'] as String?,
      size: data['size'] as dynamic,
      grade: data['grade'] as dynamic,
      angle: data['angle'] as dynamic,
      color: data['color'] as dynamic,
      finish: data['finish'] as dynamic,
      diameter: data['diameter'] as dynamic,
      stockStatus: data['stock_status'] as String?,
      availableQuantity: data['available_quantity'] as int?,
      minQuantity: data['min_quantity'] as int?,
      maxQuantity: data['max_quantity'] as int?,
      defaultQuantity: data['default_quantity'] as int?,
      warranty: data['warranty'] as dynamic,
      origin: data['origin'] as dynamic,
      leadFree: data['lead_free'] as int?,
      dzrCertified: data['dzr_certified'] as int?,
      status: data['status'] as String?,
      createdBy: data['created_by'] as dynamic,
      createdAt: data['created_at'] == null
          ? null
          : DateTime.parse(data['created_at'] as String),
      updatedAt: data['updated_at'] == null
          ? null
          : DateTime.parse(data['updated_at'] as String),
      technicalSpecification: data['technical_specification'] as String?,
      premiumProduct: data['premium_product'] as String?,
      bestSellingProduct: data['best_selling_product'] as String?,
      featuredProduct: data['featured_product'] as String?,
      weight: data['weight'] as dynamic,
      discountPercentage: data['discount_percentage'] as String?,
      brandName: data['brand_name'] as String?,
      categoryName: data['category_name'] as String?,
      subCategoryName: data['subcategory_name'] as String?,
      materialName: data['material_name'] as String?,
      images: images,
      tags: data['tags'] as List<dynamic>?,
      specifications: data['specifications'] as List<dynamic>?,
      barcodeUrl: data['barcode_url'] as String?,
    );
  }

  Map<String, dynamic> toMap() => {
    'product_id': productId,
    'title': title,
    'short_description': shortDescription,
    'brand_id': brandId,
    'category_id': categoryId,
    'material_id': materialId,
    'price': price,
    'product_type_id': productTypeId,
    'sku': sku,
    'size': size,
    'grade': grade,
    'angle': angle,
    'color': color,
    'finish': finish,
    'diameter': diameter,
    'stock_status': stockStatus,
    'available_quantity': availableQuantity,
    'min_quantity': minQuantity,
    'max_quantity': maxQuantity,
    'default_quantity': defaultQuantity,
    'warranty': warranty,
    'origin': origin,
    'lead_free': leadFree,
    'dzr_certified': dzrCertified,
    'status': status,
    'created_by': createdBy,
    'created_at': createdAt?.toIso8601String(),
    'updated_at': updatedAt?.toIso8601String(),
    'technical_specification': technicalSpecification,
    'premium_product': premiumProduct,
    'best_selling_product': bestSellingProduct,
    'featured_product': featuredProduct,
    'weight': weight,
    'discount_percentage': discountPercentage,
    'brand_name': brandName,
    'category_name': categoryName,
    'subcategory_name': subCategoryName,
    'material_name': materialName,
    'images': images,
    'tags': tags,
    'specifications': specifications,
    'barcode_url': barcodeUrl,
  };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [ProductData].
  factory ProductData.fromJson(String data) {
    return ProductData.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [ProductData] to a JSON string.
  String toJson() => json.encode(toMap());

  ProductData copyWith({
    int? productId,
    String? title,
    dynamic shortDescription,
    int? brandId,
    int? categoryId,
    int? materialId,
    String? price,
    String? productTypeId,
    String? sku,
    dynamic size,
    dynamic grade,
    dynamic angle,
    dynamic color,
    dynamic finish,
    dynamic diameter,
    String? stockStatus,
    int? availableQuantity,
    int? minQuantity,
    int? maxQuantity,
    int? defaultQuantity,
    dynamic warranty,
    dynamic origin,
    int? leadFree,
    int? dzrCertified,
    String? status,
    dynamic createdBy,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? technicalSpecification,
    String? premiumProduct,
    String? brandName,
    String? categoryName,
    String? subCategoryName,
    String? materialName,
    List<String>? images,
    List<dynamic>? tags,
    List<dynamic>? specifications,
    String? barcodeUrl,
  }) {
    return ProductData(
      productId: productId ?? this.productId,
      title: title ?? this.title,
      shortDescription: shortDescription ?? this.shortDescription,
      brandId: brandId ?? this.brandId,
      categoryId: categoryId ?? this.categoryId,
      materialId: materialId ?? this.materialId,
      price: price ?? this.price,
      productTypeId: productTypeId ?? this.productTypeId,
      sku: sku ?? this.sku,
      size: size ?? this.size,
      grade: grade ?? this.grade,
      angle: angle ?? this.angle,
      color: color ?? this.color,
      finish: finish ?? this.finish,
      diameter: diameter ?? this.diameter,
      stockStatus: stockStatus ?? this.stockStatus,
      availableQuantity: availableQuantity ?? this.availableQuantity,
      minQuantity: minQuantity ?? this.minQuantity,
      maxQuantity: maxQuantity ?? this.maxQuantity,
      defaultQuantity: defaultQuantity ?? this.defaultQuantity,
      warranty: warranty ?? this.warranty,
      origin: origin ?? this.origin,
      leadFree: leadFree ?? this.leadFree,
      dzrCertified: dzrCertified ?? this.dzrCertified,
      status: status ?? this.status,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      technicalSpecification:
          technicalSpecification ?? this.technicalSpecification,
      premiumProduct: premiumProduct ?? this.premiumProduct,
      brandName: brandName ?? this.brandName,
      categoryName: categoryName ?? this.categoryName,
      subCategoryName: subCategoryName ?? this.subCategoryName,
      materialName: materialName ?? this.materialName,
      images: images ?? this.images,
      tags: tags ?? this.tags,
      specifications: specifications ?? this.specifications,
      barcodeUrl: barcodeUrl ?? this.barcodeUrl,
    );
  }

  @override
  bool get stringify => true;

  @override
  List<Object?> get props {
    return [
      productId,
      title,
      shortDescription,
      brandId,
      categoryId,
      materialId,
      price,
      productTypeId,
      sku,
      size,
      grade,
      angle,
      color,
      finish,
      diameter,
      stockStatus,
      availableQuantity,
      minQuantity,
      maxQuantity,
      defaultQuantity,
      warranty,
      origin,
      leadFree,
      dzrCertified,
      status,
      createdBy,
      createdAt,
      updatedAt,
      technicalSpecification,
      premiumProduct,
      bestSellingProduct,
      featuredProduct,
      weight,
      discountPercentage,
      brandName,
      categoryName,
      subCategoryName,
      materialName,
      images,
      tags,
      specifications,
      barcodeUrl,
    ];
  }
}
