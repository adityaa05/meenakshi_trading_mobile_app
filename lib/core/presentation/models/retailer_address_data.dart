import 'dart:convert';

import 'package:equatable/equatable.dart';

class RetailerAddressData extends Equatable {
  final int? addressId;
  final int? clientId;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? contactNumber;
  final String? address;
  final String? state;
  final String? country;
  final int? isDefault;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  get fullName {
    return "$firstName $lastName";
  }

  const RetailerAddressData({
    this.addressId,
    this.clientId,
    this.firstName,
    this.lastName,
    this.email,
    this.contactNumber,
    this.address,
    this.state,
    this.country,
    this.isDefault,
    this.createdAt,
    this.updatedAt,
  });

  factory RetailerAddressData.fromMap(Map<String, dynamic> data) {
    return RetailerAddressData(
      addressId: data['address_id'] as int?,
      clientId: data['client_id'] as int?,
      firstName: data['first_name'] as String?,
      lastName: data['last_name'] as String?,
      email: data['email'] as String?,
      contactNumber: data['contact_number'] as String?,
      address: data['address'] as String?,
      state: data['state'] as String?,
      country: data['country'] as String?,
      isDefault: data['is_default'] as int?,
      createdAt: data['created_at'] == null
          ? null
          : DateTime.parse(data['created_at'] as String),
      updatedAt: data['updated_at'] == null
          ? null
          : DateTime.parse(data['updated_at'] as String),
    );
  }

  Map<String, dynamic> toMap() => {
    'address_id': addressId,
    'client_id': clientId,
    'first_name': firstName,
    'last_name': lastName,
    'email': email,
    'contact_number': contactNumber,
    'address': address,
    'state': state,
    'country': country,
    'is_default': isDefault,
    'created_at': createdAt?.toIso8601String(),
    'updated_at': updatedAt?.toIso8601String(),
  };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [RetailerAddressData].
  factory RetailerAddressData.fromJson(String data) {
    return RetailerAddressData.fromMap(
      json.decode(data) as Map<String, dynamic>,
    );
  }

  /// `dart:convert`
  ///
  /// Converts [RetailerAddressData] to a JSON string.
  String toJson() => json.encode(toMap());

  @override
  bool get stringify => true;

  @override
  List<Object?> get props {
    return [
      addressId,
      clientId,
      firstName,
      lastName,
      email,
      contactNumber,
      address,
      state,
      country,
      isDefault,
      createdAt,
      updatedAt,
    ];
  }
}
