import 'package:dartz/dartz.dart';

import '../../../configs/app_configs.dart';
import '../../domain/models/response.dart' as response;
import '../../exceptions/http_exception.dart';

abstract class NetworkService {
  ///Initial Base URl for all the network calls
  String get primaryBaseUrl;

  ///Function to make network calls using Dio Package
  ///
  ///[request] - Api Request type is required to specify it is POST, PUT, GET, etc.
  ///
  ///[api] - API Endpoints eg. auth/login/
  ///
  ///[baseUrl] - In some cases we might have to change the base url
  ///dynamically for different modules so we pass baseurl in the param
  ///
  ///[body] - Payload
  ///
  ///[formData] - For some APIs we might have to send payload as form data instead of JSON Structure
  ///
  ///[queryParams] - We cam specify query paramters which is visible in the url
  ///
  ///[isAuthorization] - If this is true then we will have to send Bearer token in the header data to request data from the server
  Future<Either<AppException, response.Response>> apiRequest(
    ApiRequest request,
    String api, {
    String? baseUrl,
    dynamic body,
    ApiContentType contentType = ApiContentType.json,
    Map<String, dynamic>? queryParams,
    bool isAuthorization = false,
    Function(double)? onSendProgress,
  });
}
