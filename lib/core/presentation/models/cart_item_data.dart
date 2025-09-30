import 'dart:convert';

import 'package:equatable/equatable.dart';

import '../../../configs/app_configs.dart';
import '../../../shared/utility/price_util.dart';

extension CartItemPriceExt on CartItemData {
  PriceInfo get priceInfo =>
      PriceUtils.calculatePrice(currentPrice, discountPercentage);

  double get totalPrice {
    final effectivePrice =
        priceInfo.discountedPrice ?? priceInfo.originalPrice ?? 0;
    return effectivePrice * (quantity ?? 1);
  }

  double get totalSavings {
    if (priceInfo.discount == null || priceInfo.discount == 0) return 0;
    final original = priceInfo.originalPrice ?? 0;
    final discounted = priceInfo.discountedPrice ?? original;
    return (original - discounted) * (quantity ?? 1);
  }
}

class CartItemData extends Equatable {
  final int? cartItemId;
  final int? productId;
  final int? quantity;
  final String? priceAtTimeOfAddition;
  final String? title;
  final String? sku;
  final String? currentPrice;
  final int? availableQuantity;
  final int? minQuantity;
  final int? maxQuantity;
  final String? discountPercentage;
  final String? stockStatus;
  final String? imageUrl;

  const CartItemData({
    this.cartItemId,
    this.productId,
    this.quantity,
    this.priceAtTimeOfAddition,
    this.title,
    this.sku,
    this.currentPrice,
    this.availableQuantity,
    this.minQuantity,
    this.maxQuantity,
    this.discountPercentage,
    this.stockStatus,
    this.imageUrl,
  });

  String get getItemImage {
    if (imageUrl != null && imageUrl!.isNotEmpty) {
      return "${AppConfigs.assetBaseUrl}$imageUrl";
    } else {
      return "";
    }
  }

  factory CartItemData.fromMap(Map<String, dynamic> data) => CartItemData(
    cartItemId: data['cart_item_id'] as int?,
    productId: data['product_id'] as int?,
    quantity: data['quantity'] as int?,
    priceAtTimeOfAddition: data['price_at_time_of_addition'] as String?,
    title: data['title'] as String?,
    sku: data['sku'] as String?,
    currentPrice: data['current_price'] as String?,
    availableQuantity: data['available_quantity'] as int?,
    minQuantity: data['min_quantity'] as int?,
    maxQuantity: data['max_quantity'] as int?,
    discountPercentage: data['discount_percentage'] as String?,
    stockStatus: data['stock_status'] as String?,
    imageUrl: data['image_url'] as String?,
  );

  Map<String, dynamic> toMap() => {
    'cart_item_id': cartItemId,
    'product_id': productId,
    'quantity': quantity,
    'price_at_time_of_addition': priceAtTimeOfAddition,
    'title': title,
    'sku': sku,
    'current_price': currentPrice,
    'available_quantity': availableQuantity,
    'min_quantity': minQuantity,
    'max_quantity': maxQuantity,
    'discount_percentage': discountPercentage,
    'stock_status': stockStatus,
    'image_url': imageUrl,
  };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [CartItemData].
  factory CartItemData.fromJson(String data) {
    return CartItemData.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [CartItemData] to a JSON string.
  String toJson() => json.encode(toMap());

  CartItemData copyWith({
    int? cartItemId,
    int? productId,
    int? quantity,
    String? priceAtTimeOfAddition,
    String? title,
    String? sku,
    String? currentPrice,
    int? availableQuantity,
    int? minQuantity,
    int? maxQuantity,
    String? discountPercentage,
    String? stockStatus,
    String? imageUrl,
  }) {
    return CartItemData(
      cartItemId: cartItemId ?? this.cartItemId,
      productId: productId ?? this.productId,
      quantity: quantity ?? this.quantity,
      priceAtTimeOfAddition:
          priceAtTimeOfAddition ?? this.priceAtTimeOfAddition,
      title: title ?? this.title,
      sku: sku ?? this.sku,
      currentPrice: currentPrice ?? this.currentPrice,
      availableQuantity: availableQuantity ?? this.availableQuantity,
      minQuantity: minQuantity ?? this.minQuantity,
      maxQuantity: maxQuantity ?? this.maxQuantity,
      discountPercentage: discountPercentage ?? this.discountPercentage,
      stockStatus: stockStatus ?? this.stockStatus,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  @override
  bool get stringify => true;

  @override
  List<Object?> get props {
    return [
      cartItemId,
      productId,
      quantity,
      priceAtTimeOfAddition,
      title,
      sku,
      currentPrice,
      availableQuantity,
      minQuantity,
      maxQuantity,
      discountPercentage,
      stockStatus,
      imageUrl,
    ];
  }
}
