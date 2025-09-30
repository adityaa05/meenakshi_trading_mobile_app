import '../main/app_env.dart';

class AppConfigs {
  AppConfigs._();
  static final baseUrl = EnvInfo.connectionString;
  static final assetBaseUrl = EnvInfo.assetUrl;

  static const appStoreLink = 'https://apps.apple.com/in/app/id1549816873';
  static const googlyPlayLink =
      'https://play.google.com/store/apps/details?id=com.app.meenakshitrading&hl=en';
}

///API Content Type contains two type json & formData
enum ApiContentType { json, formData }

///API Request Type with five types :-
///
///apiGet, apiPost, apiPatch, apiPut, apiDelete
enum ApiRequest { apiGet, apiPost, apiPatch, apiPut, apiDelete }
