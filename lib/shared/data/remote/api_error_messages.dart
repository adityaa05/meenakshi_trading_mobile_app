import 'package:dio/dio.dart';

class ApiErrorMessage {
  ApiErrorMessage._();
  static const String sessionError =
      "Your session has been expired please log in to continue";
  static const String dioErrorTypeCancel =
      "Request to server has been cancelled";
  static const String dioErrorTypeConnectTimeout =
      "Connection to the server has been Timed out";
  static const String dioErrorTypeDefault =
      "Unable to process your request, please try again later";
  static const String dioErrorTypeReceiveTimeout =
      "Response from server has been timed out";
  static const String dioErrorTypeResponse =
      "Server error occurred, please try again later";
  static const String dioErrorTypeSendTimeout = "Request has been timed out";
  static const String normalErrorMessage =
      "Something went wrong, please try again later";
  static const String netFailureMsg =
      "Please check your internet connection, it may be poor or disconnected";
  static const String labelLogInWarningMsg =
      "You need to logged in before use this feature, Do you want to login?";

  static String getNetworkError(error) {
    String errorDescription = "";
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.cancel:
          errorDescription = dioErrorTypeCancel;
          break;

        case DioExceptionType.receiveTimeout:
          errorDescription = dioErrorTypeReceiveTimeout;
          break;

        case DioExceptionType.sendTimeout:
          errorDescription = dioErrorTypeSendTimeout;
          break;
        case DioExceptionType.connectionTimeout:
          errorDescription = dioErrorTypeConnectTimeout;

          break;
        case DioExceptionType.badCertificate:
          errorDescription = netFailureMsg;

          break;
        case DioExceptionType.badResponse:
          errorDescription = dioErrorTypeResponse;

          break;
        case DioExceptionType.connectionError:
          errorDescription = netFailureMsg;

          break;
        case DioExceptionType.unknown:
          errorDescription = dioErrorTypeDefault;
          break;
      }
    } else {
      errorDescription = normalErrorMessage;
    }

    return errorDescription;
  }
}
