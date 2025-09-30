import 'package:dartz/dartz.dart';
import 'package:meenakshitrading/shared/data/remote/remote.dart';

import '../../../configs/api_endpoints.dart';
import '../../../configs/app_configs.dart';
import '../../../shared/domain/models/response.dart';
import '../../../shared/exceptions/http_exception.dart';

class AuthDataSource {
  final NetworkService _networkService;
  AuthDataSource(this._networkService);
  Future<Either<AppException, Response>> login(
    String email,
    String password,
  ) async {
    final response = await _networkService.apiRequest(
      ApiRequest.apiPost,
      ApiEndpoints.login,
      body: {"email": email, "password": password},
    );
    return response;
  }

  Future<Either<AppException, Response>> registerAsRetailer(payload) async {
    final response = await _networkService.apiRequest(
      ApiRequest.apiPost,
      ApiEndpoints.register,
      body: payload,
      contentType: ApiContentType.formData,
    );
    return response;
  }

  Future<Either<AppException, Response>> forgotPassword(String email) async {
    final response = await _networkService.apiRequest(
      ApiRequest.apiPost,
      ApiEndpoints.forgotPassword,
      body: {"email": email},
    );
    return response;
  }

  Future<Either<AppException, Response>> logout() async {
    final response = await _networkService.apiRequest(
      ApiRequest.apiPost,
      ApiEndpoints.logout,
      isAuthorization: true,
    );
    return response;
  }

  Future<Either<AppException, Response>> getUserDetail() async {
    final response = await _networkService.apiRequest(
      ApiRequest.apiGet,
      ApiEndpoints.userDetail,
      isAuthorization: true,
    );
    return response;
  }

  Future<Either<AppException, Response>> updateUserDetail(payload) async {
    final response = await _networkService.apiRequest(
      ApiRequest.apiPut,
      ApiEndpoints.updateProfile,
      isAuthorization: true,
      body: payload,
    );
    return response;
  }

  Future<Either<AppException, Response>> raiseNewTicket({payload}) async {
    final response = await _networkService.apiRequest(
      ApiRequest.apiPost,
      ApiEndpoints.raiseTicker,
      isAuthorization: true,
      body: payload,
    );
    return response;
  }
}
