import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meenakshitrading/core/presentation/providers/login_notifier.dart';

import '../../../shared/data/remote/network_service.dart';
import '../../../shared/domain/providers/dio_network_service_provider.dart';
import '../../data/datasource/auth_data_source.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../presentation/models/user_data.dart';
import '../../presentation/providers/forgot_password_notifier.dart';
import '../../presentation/providers/registration_notifier.dart';
import '../../presentation/providers/user_data_notifier.dart';
import '../repositories/auth_repository.dart';

final _authDataSourceProvider = Provider.family
    .autoDispose<AuthDataSource, NetworkService>(
      (_, networkService) => AuthDataSource(networkService),
    );

final _authRepositoryProvider = Provider.autoDispose<AuthRepository>((ref) {
  final NetworkService networkService = ref.watch(networkServiceProvider);

  final AuthDataSource remoteDataSource = ref.watch(
    _authDataSourceProvider(networkService),
  );

  return AuthRepositoryImpl(remoteDataSource);
});

final validEmailState = StateProvider.autoDispose<bool>((ref) {
  return false;
});

final passwordVisibleState = StateProvider.autoDispose<bool>((ref) {
  return false;
});

final loginProvider = ChangeNotifierProvider.autoDispose<LoginNotifier>((ref) {
  return LoginNotifier(ref.watch(_authRepositoryProvider));
});

final forgotPasswordProvider =
    ChangeNotifierProvider.autoDispose<ForgotPasswordNotifier>((ref) {
      return ForgotPasswordNotifier(ref.watch(_authRepositoryProvider));
    });

final userDataProvider =
    StateNotifierProvider.autoDispose<UserDataNotifier, AsyncValue<UserData?>>((
      ref,
    ) {
      final repo = ref.watch(_authRepositoryProvider);
      return UserDataNotifier(repo)..loadUserData();
    });

final registrationProvider =
    ChangeNotifierProvider.autoDispose<RegistrationNotifier>(
      (ref) => RegistrationNotifier(ref.watch(_authRepositoryProvider)),
    );
