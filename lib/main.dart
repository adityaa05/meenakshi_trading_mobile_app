import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'main/app.dart';
import 'main/app_env.dart';
import 'main/observers.dart';
import 'services/secure_storage_service.dart';
import 'shared/globals.dart';

void main() => mainCommon(AppEnvironment.DEV);

Future<void> mainCommon(AppEnvironment environment) async {
  WidgetsFlutterBinding.ensureInitialized();

  //Initializing the environment for the app to run eg. PROD, DEV or STAGING
  EnvInfo.initialize(environment);

  await SecureStorageService.init(password: appSecureStoragePwd);

  runApp(ProviderScope(observers: [Observers()], child: const MyApp()));
}
