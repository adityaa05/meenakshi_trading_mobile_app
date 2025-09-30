import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

final networkConnectivityProvider =
    StateNotifierProvider<NetworkConnectivityNotifier, bool>((ref) {
      return NetworkConnectivityNotifier();
    });

class NetworkConnectivityNotifier extends StateNotifier<bool> {
  NetworkConnectivityNotifier() : super(true) {
    _initialize();
  }

  static final Connectivity _connectivity = Connectivity();
  late StreamSubscription<List<ConnectivityResult>> _connectivitySubscription;
  late StreamSubscription<InternetConnectionStatus> _internetSubscription;

  static final InternetConnectionChecker _internetChecker =
      InternetConnectionChecker.createInstance(
        slowConnectionConfig: const SlowConnectionConfig(
          enableToCheckForSlowConnection: true,
          slowConnectionThreshold: Duration(seconds: 5),
        ),
      );

  void _initialize() {
    _connectivitySubscription = _connectivity.onConnectivityChanged.listen((
      result,
    ) {
      _checkInternetConnection();
    });

    _internetSubscription = _internetChecker.onStatusChange.listen((status) {
      bool isConnected = status == InternetConnectionStatus.connected;
      state = isConnected;
    });
  }

  Future<void> _checkInternetConnection() async {
    state = await _internetChecker.hasConnection;
  }

  static Future<bool> checkIsInternetAvailable() async {
    return await _internetChecker.hasConnection;
  }

  @override
  void dispose() {
    _connectivitySubscription.cancel();
    _internetSubscription.cancel();
    super.dispose();
  }
}
