import 'dart:io';

import 'package:dio/dio.dart';
import 'package:meenakshitrading/core/data/datasource/auth_data_source.dart';
import 'package:meenakshitrading/core/domain/repositories/auth_repository.dart';

import '../../../services/secure_storage_service.dart';
import '../../../shared/theme/app_constants.dart';
import '../../../shared/utility/ui_utils.dart';
import '../../../shared/utility/utils.dart';
import '../../presentation/models/user_data.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthDataSource _dataSource;
  AuthRepositoryImpl(this._dataSource);

  @override
  Future<UserData?> login({
    required String email,
    required String password,
  }) async {
    return await handleExceptions(() async {
      final response = await _dataSource.login(email, password);
      return response.fold(
        (exception) {
          showToast(exception.message);
          return null;
        },
        (result) async {
          if (result.status) {
            final data = UserData.fromMap(result.data['user']);
            await secureStorage.write(
              AppConstants.accessToken,
              result.data['access_token'],
            );
            await secureStorage.write(
              AppConstants.refreshToken,
              result.data['refresh_token'],
            );
            await secureStorage.write(AppConstants.retailerId, data.retailerId);
            try {
              final userType = data.roles?.first.toString();
              await secureStorage.write(
                AppConstants.userType,
                userType?.toLowerCase(),
              );
            } catch (e) {
              debugLog(e);
            }

            await secureStorage.write(
              AppConstants.savedUserData,
              data.toJson(),
            );
            await secureStorage.write(AppConstants.loginStatus, true);

            return data;
          } else {
            showToast(result.message ?? AppConstants.failureMessage);
            return null;
          }
        },
      );
    });
  }

  @override
  Future<bool> forgotPassword({required String email}) async {
    final response = await _dataSource.forgotPassword(email);
    return response.fold(
      (exception) {
        showToast(exception.message);
        return false;
      },
      (result) async {
        if (result.status) {
          return true;
        } else {
          showToast(result.message ?? AppConstants.failureMessage);
          return false;
        }
      },
    );
  }

  @override
  Future<UserData?> getUserData() async {
    return await handleExceptions(() async {
      final response = await _dataSource.getUserDetail();
      return response.fold(
        (exception) {
          return null;
        },
        (result) async {
          if (result.status) {
            final data = UserData.fromMap(result.data);
            return data;
          } else {
            return null;
          }
        },
      );
    });
  }

  @override
  Future<bool> logout() async {
    final response = await _dataSource.logout();
    return response.fold(
      (exception) {
        showToast(exception.message);
        return false;
      },
      (result) async {
        if (result.status) {
          return true;
        } else {
          showToast(result.message ?? AppConstants.failureMessage);
          return false;
        }
      },
    );
  }

  @override
  Future<bool> registerAsRetailer({
    required Map<String, dynamic> fields,
    required Map<String, File> files,
  }) async {
    return await handleExceptions(() async {
          final formData = FormData.fromMap({
            ...fields,
            for (final entry in files.entries)
              entry.key: await MultipartFile.fromFile(
                entry.value.path,
                filename: entry.value.path.split('/').last,
                contentType: detectMediaType(entry.value.path),
              ),
          });
          final response = await _dataSource.registerAsRetailer(formData);
          return response.fold(
            (exception) {
              showToast(exception.message);
              return false;
            },
            (result) {
              if (result.status) {
                return true;
              } else {
                showToast(result.message ?? AppConstants.failureMessage);
                return false;
              }
            },
          );
        }) ??
        false;
  }

  @override
  Future<bool> raiseNewTicket({required payload}) async {
    final response = await _dataSource.raiseNewTicket(payload: payload);
    return response.fold(
      (e) {
        showToast(e.message);
        return false;
      },
      (result) {
        if (result.status) {
          showToast(result.message);
          return true;
        } else {
          showToast("Failed to submit, please try again");
          return false;
        }
      },
    );
  }

  @override
  Future<bool> updateUserDetail({required payload}) async {
    final response = await _dataSource.updateUserDetail(payload);
    return response.fold(
      (e) {
        showToast(e.message);
        return false;
      },
      (result) {
        if (result.status) {
          showToast(result.message);
          return true;
        } else {
          showToast("Failed to update, please try again");
          return false;
        }
      },
    );
  }
}
