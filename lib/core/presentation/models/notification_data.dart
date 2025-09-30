import 'dart:convert';

import 'package:equatable/equatable.dart';

class NotificationData extends Equatable {
  final int? notificationId;
  final int? userId;
  final String? title;
  final String? message;
  final String? type;
  final int? isRead;
  final DateTime? createdAt;
  final dynamic readAt;
  final int? orderId;

  const NotificationData({
    this.notificationId,
    this.userId,
    this.title,
    this.message,
    this.type,
    this.isRead,
    this.createdAt,
    this.readAt,
    this.orderId,
  });

  factory NotificationData.fromMap(Map<String, dynamic> data) {
    return NotificationData(
      notificationId: data['notification_id'] as int?,
      userId: data['user_id'] as int?,
      title: data['title'] as String?,
      message: data['message'] as String?,
      type: data['type'] as String?,
      isRead: data['is_read'] as int?,
      createdAt: data['created_at'] == null
          ? null
          : DateTime.parse(data['created_at'] as String),
      readAt: data['read_at'] as dynamic,
      orderId: data['order_id'] as int?,
    );
  }

  Map<String, dynamic> toMap() => {
    'notification_id': notificationId,
    'user_id': userId,
    'title': title,
    'message': message,
    'type': type,
    'is_read': isRead,
    'created_at': createdAt?.toIso8601String(),
    'read_at': readAt,
    'order_id': orderId,
  };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [NotificationData].
  factory NotificationData.fromJson(String data) {
    return NotificationData.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [NotificationData] to a JSON string.
  String toJson() => json.encode(toMap());

  @override
  bool get stringify => true;

  @override
  List<Object?> get props {
    return [
      notificationId,
      userId,
      title,
      message,
      type,
      isRead,
      createdAt,
      readAt,
      orderId,
    ];
  }
}
