import 'dart:async';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:meenakshitrading/main/app_router.dart';

import '../data/remote/remote.dart';
import '../domain/models/response.dart' as response;
import '../exceptions/http_exception.dart';
import '../utility/utils.dart';

mixin ExceptionHandlerMixin on NetworkService {
  Future<Either<AppException, response.Response>>
  handleException<T extends Object>(
    Future<Response<dynamic>> Function() handler, {
    String endpoint = '',
  }) async {
    try {
      final res = await handler();
      final responseData = response.Response.fromJson(
        res.data,
        res.statusCode ?? 400,
      );
      return Right(responseData);
    } catch (e, st) {
      String message = '';
      String identifier = '';
      int statusCode = 0;
      debugLog("RESPONSE --- ${e.toString()}");
      debugLog("RESPONSE --- STACK ${st.toString()}");

      switch (e.runtimeType) {
        case const (SocketException):
          e as SocketException;
          message = 'Unable to connect to the server.';
          statusCode = 0;
          identifier = 'Socket Exception ${e.message}\n at  $endpoint';
          break;

        case const (DioException):
          e as DioException;
          debugLog("SERVER ERROR RESPONSE ${e.response}");
          final responseStatusCode = e.response?.statusCode ?? 0;

          if (responseStatusCode == 401 || responseStatusCode == 403) {
            // Try to refresh token before logging out
            final refreshed = await (this as DioNetworkService).refreshToken();
            if (refreshed) {
              // Retry original request
              try {
                final retryRes = await handler();
                final responseData = response.Response.fromJson(
                  retryRes.data,
                  retryRes.statusCode ?? 400,
                );
                return Right(responseData);
              } catch (retryErr) {
                debugLog("Retry after refresh failed: $retryErr");
              }
            }

            // Refresh failed → logout
            AppRouter.logout();
            return Left(
              AppException(
                message: "Session expired. Please login again.",
                statusCode: responseStatusCode,
                identifier: 'Expired token at $endpoint',
              ),
            );
          } else if (responseStatusCode >= 400 && responseStatusCode < 500) {
            statusCode = responseStatusCode;
            try {
              message = e.response?.data['message'];
            } catch (ex) {
              try {
                message = e.response?.data['error'];
              } catch (_) {
                message = ApiErrorMessage.getNetworkError(ex);
              }
            }
          } else {
            message = ApiErrorMessage.getNetworkError(e);
            statusCode = 1;
          }
          identifier = 'DioError ${e.message} \nat  $endpoint';
          break;

        default:
          message = 'Something went wrong, please try again';
          statusCode = 2;
          identifier = 'Unknown error ${e.toString()}\n at $endpoint';
      }

      return Left(
        AppException(
          message: message,
          statusCode: statusCode,
          identifier: identifier,
        ),
      );
    }
  }
}
