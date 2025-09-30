import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meenakshitrading/core/domain/repositories/auth_repository.dart';
import 'package:meenakshitrading/shared/utility/ui_utils.dart';

import '../../../main/routes_constant.dart';
import '../../../services/secure_storage_service.dart';
import '../../../shared/theme/app_constants.dart';
import '../../../shared/utility/common_dialogs.dart';
import '../models/user_data.dart';

class UserDataNotifier extends StateNotifier<AsyncValue<UserData?>> {
  UserDataNotifier(this._authRepository) : super(const AsyncValue.loading());

  final AuthRepository _authRepository;

  /// Load user data from repo with fallback to local
  Future<void> loadUserData() async {
    state = const AsyncValue.loading();
    final user = await _authRepository.getUserData();
    if (user != null) {
      // ✅ Save to secure storage for future fallback
      await secureStorage.write(AppConstants.savedUserData, user.toJson());
      state = AsyncValue.data(user);
    } else {
      // 🔄 fallback
      final localUser = secureStorage.getLocalUserData();
      if (localUser != null) {
        state = AsyncValue.data(localUser);
      } else {
        state = AsyncValue.error("Failed to load user data", StackTrace.empty);
      }
    }
  }

  UserData? getUserData() => state.asData?.value;

  performLogout(BuildContext context) async {
    final result = await CommonDialogs.showConfirmationDialog(
      context,
      title: "Confirm Logout?",
      content: "Are you sure, you want to logout?",
      confirmText: "Logout",
    );

    if (result == true) {
      if (!context.mounted) return;
      showLoaderDialog(context, "Logging out...");
      final success = await _authRepository.logout();
      if (!context.mounted) return;
      GoRouter.of(context).pop();
      if (success) {
        await secureStorage.erase();
        showToast("Logged out successully");
        if (context.mounted) {
          GoRouter.of(context).pushReplacementNamed(RoutesConstant.login);
        }
      }
    }
  }

  updateUserDetail(BuildContext context, payload) async {
    showLoaderDialog(context, "Updating...");
    final success = await _authRepository.updateUserDetail(payload: payload);
    if (!context.mounted) return;
    GoRouter.of(context).pop();
    if (success) {
      if (context.mounted) {
        GoRouter.of(context).pop();
      }
    }
  }

  raiseNewTicket(BuildContext context, payload) async {
    showLoaderDialog(context, "Please wait...");
    final success = await _authRepository.raiseNewTicket(payload: payload);
    if (!context.mounted) return;
    GoRouter.of(context).pop();
    if (success) {
      if (context.mounted) {
        GoRouter.of(context).pop();
      }
    }
  }

  /// Called from EditPage after updating details
  // Future<void> updateUserData(UserData updatedUser) async {
  //   try {
  //     // ✅ Save to API
  //     final savedUser = await _userRepository.updateUserProfile(updatedUser);
  //     // ✅ Save local copy
  //     await secureStorage.setString(
  //       AppConstants.savedUserData,
  //       savedUser.toJson(),
  //     );
  //     state = AsyncValue.data(savedUser);
  //   } catch (e, st) {
  //     state = AsyncValue.error(e, st);
  //   }
  // }
}
