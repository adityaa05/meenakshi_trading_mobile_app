import 'package:dartz/dartz.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';

import '../../exceptions/http_exception.dart';

class Response {
  final bool status;
  final dynamic data;
  final String? message;
  final dynamic error;
  final int statusCode;

  Response({
    required this.status,
    required this.data,
    required this.message,
    required this.statusCode,
    required this.error,
  });
  factory Response.fromJson(dynamic json, int statusCode) {
    bool status = isSuccess(statusCode);
    return Response(
      status: status,
      data: json,
      message: (json is Map) ? (json['message'] as String?) : null,
      error: (json is Map) ? (json['error'] as String?) : null,
      statusCode: statusCode,
    );
  }

  @override
  String toString() {
    return 'status=$status\nmessage=$message\ndata=$data\nerror=$error\nstatuscode=$statusCode';
  }
}

extension ResponseExtension on Response {
  Right<AppException, Response> get toRight => Right(this);
}
