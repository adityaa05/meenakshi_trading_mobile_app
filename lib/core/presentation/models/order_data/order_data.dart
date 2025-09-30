import 'dart:convert';

import 'package:equatable/equatable.dart';

import 'challan.dart';

class OrderData extends Equatable {
  final int? orderId;
  final int? clientId;
  final DateTime? orderDate;
  final String? status;
  final String? totalAmount;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? orderNumber;
  final String? remarks;
  final dynamic notes;
  final String? paymentMethod;
  final dynamic shippingAddressId;
  final int? createdByUserId;
  final String? businessName;
  final dynamic shippingFirstName;
  final dynamic shippingLastName;
  final dynamic shippingAddress;
  final dynamic shippingContactNumber;
  final String? createdBySalespersonName;
  final String? userType;
  final Challan? challan;

  const OrderData({
    this.orderId,
    this.clientId,
    this.orderDate,
    this.status,
    this.totalAmount,
    this.createdAt,
    this.updatedAt,
    this.orderNumber,
    this.remarks,
    this.notes,
    this.paymentMethod,
    this.shippingAddressId,
    this.createdByUserId,
    this.businessName,
    this.shippingFirstName,
    this.shippingLastName,
    this.shippingAddress,
    this.shippingContactNumber,
    this.createdBySalespersonName,
    this.userType,
    this.challan,
  });

  factory OrderData.fromMap(Map<String, dynamic> data) => OrderData(
    orderId: data['order_id'] as int?,
    clientId: data['client_id'] as int?,
    orderDate: data['order_date'] == null
        ? null
        : DateTime.parse(data['order_date'] as String),
    status: data['status'] as String?,
    totalAmount: data['total_amount'] as String?,
    createdAt: data['created_at'] == null
        ? null
        : DateTime.parse(data['created_at'] as String),
    updatedAt: data['updated_at'] == null
        ? null
        : DateTime.parse(data['updated_at'] as String),
    orderNumber: data['order_number'] as String?,
    remarks: data['remarks'] as String?,
    notes: data['notes'] as dynamic,
    paymentMethod: data['payment_method'] as String?,
    shippingAddressId: data['shipping_address_id'] as dynamic,
    createdByUserId: data['created_by_user_id'] as int?,
    businessName: data['business_name'] as String?,
    shippingFirstName: data['shipping_first_name'] as dynamic,
    shippingLastName: data['shipping_last_name'] as dynamic,
    shippingAddress: data['shipping_address'] as dynamic,
    shippingContactNumber: data['shipping_contact_number'] as dynamic,
    createdBySalespersonName: data['created_by_salesperson_name'] as String?,
    userType: data['user_type'] as String?,
    challan: data['challan'] == null
        ? null
        : Challan.fromMap(data['challan'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toMap() => {
    'order_id': orderId,
    'client_id': clientId,
    'order_date': orderDate?.toIso8601String(),
    'status': status,
    'total_amount': totalAmount,
    'created_at': createdAt?.toIso8601String(),
    'updated_at': updatedAt?.toIso8601String(),
    'order_number': orderNumber,
    'remarks': remarks,
    'notes': notes,
    'payment_method': paymentMethod,
    'shipping_address_id': shippingAddressId,
    'created_by_user_id': createdByUserId,
    'business_name': businessName,
    'shipping_first_name': shippingFirstName,
    'shipping_last_name': shippingLastName,
    'shipping_address': shippingAddress,
    'shipping_contact_number': shippingContactNumber,
    'created_by_salesperson_name': createdBySalespersonName,
    'user_type': userType,
    'challan': challan?.toMap(),
  };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [OrderData].
  factory OrderData.fromJson(String data) {
    return OrderData.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [OrderData] to a JSON string.
  String toJson() => json.encode(toMap());

  @override
  bool get stringify => true;

  @override
  List<Object?> get props {
    return [
      orderId,
      clientId,
      orderDate,
      status,
      totalAmount,
      createdAt,
      updatedAt,
      orderNumber,
      remarks,
      notes,
      paymentMethod,
      shippingAddressId,
      createdByUserId,
      businessName,
      shippingFirstName,
      shippingLastName,
      shippingAddress,
      shippingContactNumber,
      createdBySalespersonName,
      userType,
      challan,
    ];
  }
}
