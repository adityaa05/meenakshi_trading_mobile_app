// ignore_for_file: constant_identifier_names
enum AppEnvironment { DEV, STAGING, PROD }

abstract class EnvInfo {
  static AppEnvironment _environment = AppEnvironment.DEV;

  static void initialize(AppEnvironment environment) {
    EnvInfo._environment = environment;
  }

  static String get envName => _environment._envName;
  static String get connectionString => _environment._connectionString;
  static String get assetUrl => _environment._assetUrl;
  static AppEnvironment get environment => _environment;
  static bool get isProduction => _environment == AppEnvironment.PROD;
}

extension _EnvProperties on AppEnvironment {
  static const _connectionStrings = {
    AppEnvironment.DEV: 'http://103.87.173.134:3008/api/v1/mobile/',
    AppEnvironment.STAGING: '',
    AppEnvironment.PROD: '',
  };

  static const _assetUrls = {
    AppEnvironment.DEV: 'http://103.87.173.134:3008',
    AppEnvironment.STAGING: '',
    AppEnvironment.PROD: '',
  };

  static const _envs = {
    AppEnvironment.DEV: 'dev',
    AppEnvironment.STAGING: 'staging',
    AppEnvironment.PROD: 'prod',
  };

  String get _envName => _envs[this]!;
  String get _connectionString => _connectionStrings[this]!;
  String get _assetUrl => _assetUrls[this]!;
}
