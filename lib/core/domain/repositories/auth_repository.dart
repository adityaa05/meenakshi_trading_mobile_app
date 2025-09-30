import 'dart:io';

import '../../presentation/models/user_data.dart';

abstract class AuthRepository {
  Future<UserData?> login({required String email, required String password});
  Future<bool> forgotPassword({required String email});
  Future<UserData?> getUserData();
  Future<bool> logout();
  Future<bool> registerAsRetailer({
    required Map<String, dynamic> fields,
    required Map<String, File> files,
  });

  Future<bool> raiseNewTicket({required payload});
  Future<bool> updateUserDetail({required payload});
}
