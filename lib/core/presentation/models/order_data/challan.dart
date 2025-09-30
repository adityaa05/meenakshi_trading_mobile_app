import 'dart:convert';

import 'package:equatable/equatable.dart';

import '../../../../configs/app_configs.dart';

class Challan extends Equatable {
  final int? challanId;
  final int? orderId;
  final String? challanNumber;
  final String? filePath;
  final DateTime? generatedAt;

  const Challan({
    this.challanId,
    this.orderId,
    this.challanNumber,
    this.filePath,
    this.generatedAt,
  });

  String get getFilePath {
    if (filePath != null && filePath!.isNotEmpty) {
      return "${AppConfigs.assetBaseUrl}/$filePath";
    } else {
      return "";
    }
  }

  factory Challan.fromMap(Map<String, dynamic> data) => Challan(
    challanId: data['challan_id'] as int?,
    orderId: data['order_id'] as int?,
    challanNumber: data['challan_number'] as String?,
    filePath: data['file_path'] as String?,
    generatedAt: data['generated_at'] == null
        ? null
        : DateTime.parse(data['generated_at'] as String),
  );

  Map<String, dynamic> toMap() => {
    'challan_id': challanId,
    'order_id': orderId,
    'challan_number': challanNumber,
    'file_path': filePath,
    'generated_at': generatedAt?.toIso8601String(),
  };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [Challan].
  factory Challan.fromJson(String data) {
    return Challan.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [Challan] to a JSON string.
  String toJson() => json.encode(toMap());

  @override
  bool get stringify => true;

  @override
  List<Object?> get props {
    return [challanId, orderId, challanNumber, filePath, generatedAt];
  }
}
