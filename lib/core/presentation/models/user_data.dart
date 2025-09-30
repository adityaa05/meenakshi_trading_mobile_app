import 'dart:convert';

import 'package:equatable/equatable.dart';

class UserData extends Equatable {
  final int? id;
  final String? name;
  final List<dynamic>? roles;
  final String? email;
  final String? phone;
  final int? retailerId;

  const UserData({
    this.id,
    this.name,
    this.roles,
    this.email,
    this.phone,
    this.retailerId,
  });

  factory UserData.fromMap(Map<String, dynamic> data) => UserData(
    id: data['id'] as int?,
    name: data['name'] as String?,
    roles: data['roles'] as List<dynamic>?,
    email: data['email'] as String?,
    phone: data['phone'] as String?,
    retailerId: data['retailerId'] as int?,
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'roles': roles,
    'email': email,
    'phone': phone,
    'retailerId': retailerId,
  };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [UserData].
  factory UserData.fromJson(String data) {
    return UserData.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [UserData] to a JSON string.
  String toJson() => json.encode(toMap());

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [id, name, roles, email, phone, retailerId];
}
