import 'dart:convert';

import 'package:equatable/equatable.dart';

class RetailerData extends Equatable {
  final int? clientId;
  final String? businessName;
  final dynamic contactName;
  final String? contactNumber;
  final dynamic gstin;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? contactPerson;
  final String? contactEmail;
  final String? approvalStatus;
  final dynamic remarks;
  final dynamic address;

  const RetailerData({
    this.clientId,
    this.businessName,
    this.contactName,
    this.contactNumber,
    this.gstin,
    this.createdAt,
    this.updatedAt,
    this.contactPerson,
    this.contactEmail,
    this.approvalStatus,
    this.remarks,
    this.address,
  });

  factory RetailerData.fromMap(Map<String, dynamic> data) => RetailerData(
    clientId: data['client_id'] as int?,
    businessName: data['business_name'] as String?,
    contactName: data['contact_name'] as dynamic,
    contactNumber: data['contact_number'] as String?,
    gstin: data['gstin'] as dynamic,
    createdAt: data['created_at'] == null
        ? null
        : DateTime.parse(data['created_at'] as String),
    updatedAt: data['updated_at'] == null
        ? null
        : DateTime.parse(data['updated_at'] as String),
    contactPerson: data['contact_person'] as String?,
    contactEmail: data['contact_email'] as String?,
    approvalStatus: data['approval_status'] as String?,
    remarks: data['remarks'] as dynamic,
    address: data['address'] as dynamic,
  );

  Map<String, dynamic> toMap() => {
    'client_id': clientId,
    'business_name': businessName,
    'contact_name': contactName,
    'contact_number': contactNumber,
    'gstin': gstin,
    'created_at': createdAt?.toIso8601String(),
    'updated_at': updatedAt?.toIso8601String(),
    'contact_person': contactPerson,
    'contact_email': contactEmail,
    'approval_status': approvalStatus,
    'remarks': remarks,
    'address': address,
  };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [RetailerData].
  factory RetailerData.fromJson(String data) {
    return RetailerData.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [RetailerData] to a JSON string.
  String toJson() => json.encode(toMap());

  @override
  bool get stringify => true;

  @override
  List<Object?> get props {
    return [
      clientId,
      businessName,
      contactName,
      contactNumber,
      gstin,
      createdAt,
      updatedAt,
      contactPerson,
      contactEmail,
      approvalStatus,
      remarks,
      address,
    ];
  }
}
