import 'dart:convert';

import 'package:equatable/equatable.dart';
import 'package:meenakshitrading/core/presentation/models/cart_item_data.dart';

class CartResponse extends Equatable {
  final List<CartItemData>? cartItems;
  final int? totalItems;
  final num? totalAmount;

  const CartResponse({this.cartItems, this.totalItems, this.totalAmount});

  factory CartResponse.fromMap(Map<String, dynamic> data) => CartResponse(
    cartItems: (data['cart_items'] as List<dynamic>?)
        ?.map((e) => CartItemData.fromMap(e))
        .toList(),
    totalItems: data['total_items'] as int?,
    totalAmount: data['total_amount'] as num?,
  );

  Map<String, dynamic> toMap() => {
    'cart_items': cartItems,
    'total_items': totalItems,
    'total_amount': totalAmount,
  };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [CartResponse].
  factory CartResponse.fromJson(String data) {
    return CartResponse.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [CartResponse] to a JSON string.
  String toJson() => json.encode(toMap());

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [cartItems, totalItems, totalAmount];
}
