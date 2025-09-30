import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:meenakshitrading/shared/theme/app_constants.dart';

import '../../../configs/api_endpoints.dart';
import '../../../configs/app_configs.dart';
import '../../../services/secure_storage_service.dart';
import '../../domain/models/response.dart' as response;
import '../../exceptions/http_exception.dart';
import '../../mixins/exception_handler_mixin.dart';
import '../../utility/utils.dart';
import 'remote.dart';

class DioNetworkService extends NetworkService with ExceptionHandlerMixin {
  final Dio dio;
  DioNetworkService(this.dio) {
    if (kDebugMode) {
      dio.interceptors.add(DioInterceptor());
    }
  }

  @override
  String get primaryBaseUrl => AppConfigs.baseUrl;

  @override
  Future<Either<AppException, response.Response>> apiRequest(
    ApiRequest request,
    String api, {
    String? baseUrl,
    dynamic body,
    ApiContentType contentType = ApiContentType.json,
    Map<String, dynamic>? queryParams,
    bool isAuthorization = false,
    Function(double)? onSendProgress,
  }) async {
    final header = getHeader(contentType, isAuthorization);
    dio.options = BaseOptions(
      baseUrl: baseUrl ?? primaryBaseUrl,
      headers: header,
      receiveTimeout: const Duration(minutes: 3),
      connectTimeout: const Duration(minutes: 3),
      sendTimeout: const Duration(minutes: 3),
      contentType: (contentType == ApiContentType.json)
          ? ApiEndpoints.jsonContentType
          : ApiEndpoints.formDataContentType,
    );
    late Either<AppException, response.Response> apiResponse;
    switch (request) {
      case ApiRequest.apiGet:
        apiResponse = await get(api, queryParameters: queryParams);
        break;
      case ApiRequest.apiPost:
        apiResponse = await post(
          api,
          data: body,
          onSendProgress: onSendProgress,
        );
        break;
      case ApiRequest.apiPatch:
        apiResponse = await patch(api, data: body);
        break;
      case ApiRequest.apiPut:
        apiResponse = await put(api, data: body);
        break;
      case ApiRequest.apiDelete:
        apiResponse = await delete(api, data: body);
        break;
    }
    return apiResponse;
  }

  /// get auth header
  Map<String, String> getHeader(
    ApiContentType contentType,
    bool isAuthorization,
  ) {
    final header = {
      ApiEndpoints.contentTypeKey: (contentType == ApiContentType.json)
          ? ApiEndpoints.jsonContentType
          : ApiEndpoints.formDataContentType,
    };
    if (isAuthorization == true) {
      header[ApiEndpoints.authorizationKey] =
          "${ApiEndpoints.bearerKey}${secureStorage.getToken()}";
    }
    return header;
  }

  Future<Either<AppException, response.Response>> post(
    String endpoint, {
    dynamic data,
    Function(double)? onSendProgress,
  }) {
    final res = handleException(
      () => dio.post(
        endpoint,
        data: data,
        onSendProgress: (int sent, int total) {
          final progress = (sent / total).clamp(
            0.0,
            1.0,
          ); // Ensure the value is between 0.0 and 1.0
          onSendProgress?.call(progress);
        },
      ),
      endpoint: endpoint,
    );
    return res;
  }

  Future<Either<AppException, response.Response>> get(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
  }) {
    final res = handleException(
      () => dio.get(endpoint, queryParameters: queryParameters),
      endpoint: endpoint,
    );

    return res;
  }

  Future<Either<AppException, response.Response>> delete(
    String endpoint, {
    data,
  }) {
    final res = handleException(
      () => dio.delete(endpoint, data: data),
      endpoint: endpoint,
    );
    return res;
  }

  Future<Either<AppException, response.Response>> put(String endpoint, {data}) {
    final res = handleException(
      () => dio.put(endpoint, data: data),
      endpoint: endpoint,
    );
    return res;
  }

  Future<Either<AppException, response.Response>> patch(
    String endpoint, {
    data,
  }) {
    final res = handleException(
      () => dio.patch(endpoint, data: data),
      endpoint: endpoint,
    );
    return res;
  }

  Future<bool> refreshToken() async {
    final refreshToken = secureStorage.getRefreshToken();
    if (refreshToken.trim().isEmpty) return false;

    try {
      final res = await apiRequest(
        ApiRequest.apiPost,
        ApiEndpoints.refreshToken,
        body: {"refresh_token": refreshToken},
      );

      return await res.fold(
        (e) {
          debugLog(e);
          return false;
        },
        (result) async {
          final newAccessToken = result.data['access_token'] as String?;
          if (newAccessToken != null && newAccessToken.isNotEmpty) {
            await secureStorage.write(AppConstants.accessToken, newAccessToken);
            return true;
          }
          return false;
        },
      );
    } catch (e) {
      debugLog("Token refresh failed: $e");
    }
    return false;
  }
}
