import 'package:get_secure_storage/get_secure_storage.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';

import '../core/presentation/models/user_data.dart';
import '../shared/theme/app_constants.dart';

class SecureStorageService {
  // Private constructor
  SecureStorageService._internal();

  // Singleton instance
  static final SecureStorageService _instance =
      SecureStorageService._internal();

  // Factory constructor
  factory SecureStorageService() {
    return _instance;
  }

  // Storage instance
  late GetSecureStorage _storage;

  // Initialization method
  static Future<void> init({required String password}) async {
    await GetSecureStorage.init(
      password: password,
      container: AppConstants.secureStorageName,
    );
    _instance._storage = GetSecureStorage(
      password: password,
      container: AppConstants.secureStorageName,
    );
  }

  // Write data
  Future<void> write(String key, dynamic value) async {
    await _storage.write(key, value);
  }

  // Read data
  T? read<T>(String key) {
    return _storage.read<T>(key);
  }

  int getInt(String key) {
    return _storage.read<int?>(key) ?? 0;
  }

  String getString(String key) {
    return _storage.read<String?>(key) ?? "";
  }

  bool getBool(String key) {
    return _storage.read<bool?>(key) ?? false;
  }

  double getDouble(String key) {
    return _storage.read<double?>(key) ?? 0.0;
  }

  String getToken() {
    return getString(AppConstants.accessToken);
  }

  String getRefreshToken() {
    return getString(AppConstants.refreshToken);
  }

  bool isLoggedIn() {
    return getBool(AppConstants.loginStatus);
  }

  int getRetailerId() {
    return getInt(AppConstants.retailerId);
  }

  String getUserType() {
    return getString(AppConstants.userType);
  }

  UserData? getLocalUserData() {
    try {
      final userDataJson = getString(AppConstants.savedUserData);
      if (userDataJson.validate() == true) {
        final userData = UserData.fromJson(userDataJson);
        return userData;
      } else {
        return null;
      }
    } catch (e) {
      debugLog("getLocalUserData:$e");
      return null;
    }
  }

  // Remove data
  Future<void> remove(String key) async {
    await _storage.remove(key);
  }

  // Listen to changes
  Function? listen(VoidCallback callback) {
    return _storage.listen(callback);
  }

  // Listen to changes on a specific key
  Function? listenKey(String key, Function(dynamic) callback) {
    return _storage.listenKey(key, callback);
  }

  // Dispose listener
  void disposeListener(Function? listener) {
    listener?.call();
  }

  // Erase all data
  Future<void> erase() async {
    await _storage.erase();
  }

  // Static method to create and use different containers
  static Future<SecureStorageService> getContainer(
    String container, {
    required String password,
  }) async {
    await GetSecureStorage.init(container: container, password: password);
    return SecureStorageService._internal()
      .._storage = GetSecureStorage(password: password, container: container);
  }
}

final secureStorage = SecureStorageService();
