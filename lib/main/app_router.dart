import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:meenakshitrading/core/presentation/models/category_ui_model.dart';
import 'package:meenakshitrading/core/presentation/screens/add_address_page.dart';
import 'package:meenakshitrading/core/presentation/screens/checkout_page.dart';
import 'package:meenakshitrading/core/presentation/screens/contact_us_page.dart';
import 'package:meenakshitrading/core/presentation/screens/dashboard_page.dart';
import 'package:meenakshitrading/core/presentation/screens/forgot_password_page.dart';
import 'package:meenakshitrading/core/presentation/screens/login_page.dart';
import 'package:meenakshitrading/core/presentation/screens/my_address_page.dart';
import 'package:meenakshitrading/core/presentation/screens/my_order_page.dart';
import 'package:meenakshitrading/core/presentation/screens/product_search_page.dart';
import 'package:meenakshitrading/core/presentation/screens/registration_page.dart';
import 'package:meenakshitrading/core/presentation/screens/update_profile_page.dart';
import 'package:meenakshitrading/core/presentation/screens/welcome_page.dart';
import 'package:meenakshitrading/main/routes_constant.dart';
import 'package:meenakshitrading/services/secure_storage_service.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';

import '../core/presentation/models/product_data.dart';
import '../core/presentation/screens/notification_page.dart';
import '../core/presentation/screens/product_detail_page.dart';
import '../core/presentation/screens/product_filter_page.dart';
import '../core/presentation/screens/splash_page.dart';
import '../shared/utility/ui_utils.dart';

class AppRouter {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static final List<NavigatorObserver> _observers = [_MyNavigatorObserver()];

  static const String restorationScopeId = 'app_restoration_scope';

  static logout() async {
    final context = navigatorKey.currentState?.context;
    if (context != null && context.mounted == true) {
      await secureStorage.erase(); // clear tokens first
      showToast("Your session has expired, please login again to continue");
      router.goNamed(RoutesConstant.welcome);
    }
  }

  static final GoRouter router = GoRouter(
    initialLocation: "/",
    navigatorKey: navigatorKey,
    observers: _observers,
    restorationScopeId: restorationScopeId,
    routes: [
      GoRoute(
        path: '/',
        name: RoutesConstant.splash,
        builder: (context, state) => const SplashPage(),
      ),

      GoRoute(
        path: '/${RoutesConstant.welcome}',
        name: RoutesConstant.welcome,
        pageBuilder: (context, state) => slideFromRight(const WelcomePage()),
      ),
      GoRoute(
        path: '/${RoutesConstant.registration}',
        name: RoutesConstant.registration,
        pageBuilder: (context, state) =>
            slideFromRight(const RegistrationPage()),
      ),
      GoRoute(
        path: '/${RoutesConstant.login}',
        name: RoutesConstant.login,
        pageBuilder: (context, state) => slideFromRight(const LoginPage()),
      ),
      GoRoute(
        path: '/${RoutesConstant.dashboard}',
        name: RoutesConstant.dashboard,
        pageBuilder: (context, state) => slideFromRight(const DashboardPage()),
      ),
      GoRoute(
        path: '/${RoutesConstant.forgotPassword}',
        name: RoutesConstant.forgotPassword,
        pageBuilder: (context, state) =>
            slideFromRight(const ForgotPasswordPage()),
      ),

      GoRoute(
        path: '/${RoutesConstant.filter}',
        name: RoutesConstant.filter,
        pageBuilder: (context, state) =>
            slideFromRight(const ProductFilterPage()),
      ),

      GoRoute(
        path: '/${RoutesConstant.productSearch}',
        name: RoutesConstant.productSearch,
        pageBuilder: (context, state) => slideFromRight(
          ProductSearchPage(categoryData: state.extra as CategoryUIModel?),
        ),
      ),
      GoRoute(
        path: '/${RoutesConstant.myOrders}',
        name: RoutesConstant.myOrders,
        pageBuilder: (context, state) => slideFromRight(const MyOrderPage()),
      ),
      GoRoute(
        path: '/${RoutesConstant.notifications}',
        name: RoutesConstant.notifications,
        pageBuilder: (context, state) =>
            slideFromRight(const NotificationPage()),
      ),
      GoRoute(
        path: '/${RoutesConstant.productDetail}:id',
        name: RoutesConstant.productDetail,
        pageBuilder: (context, state) {
          // final id = state.pathParameters['id']!; // 👈 from path
          final product =
              state.extra as ProductData?; // 👈 full object if passed

          return slideFromRight(ProductDetailPage(product: product));
        },
      ),
      GoRoute(
        path: '/${RoutesConstant.checkout}',
        name: RoutesConstant.checkout,
        pageBuilder: (context, state) => slideFromRight(const CheckoutPage()),
      ),
      GoRoute(
        path: '/${RoutesConstant.myAddress}',
        name: RoutesConstant.myAddress,
        pageBuilder: (context, state) => slideFromRight(const MyAddressPage()),
      ),
      GoRoute(
        path: '/${RoutesConstant.addAddress}',
        name: RoutesConstant.addAddress,
        pageBuilder: (context, state) =>
            slideFromRight(AddAddressPage(retailerId: state.extra as int?)),
      ),
      GoRoute(
        path: '/${RoutesConstant.contactUs}',
        name: RoutesConstant.contactUs,
        pageBuilder: (context, state) => slideFromRight(const ContactUsPage()),
      ),
      GoRoute(
        path: '/${RoutesConstant.updateProfile}',
        name: RoutesConstant.updateProfile,
        pageBuilder: (context, state) =>
            slideFromRight(const UpdateProfilePage()),
      ),
    ],
    errorBuilder: (context, state) {
      return Scaffold(body: Center(child: Text('Error: ${state.error}')));
    },
  );
}

class _MyNavigatorObserver extends NavigatorObserver {
  @override
  void didPush(Route route, Route? previousRoute) {
    super.didPush(route, previousRoute);
    debugLog('Pushed route: ${route.settings.name}');
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    super.didPop(route, previousRoute);
    debugLog('Popped route: ${route.settings.name}');
  }

  @override
  void didReplace({Route? newRoute, Route? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    debugLog(
      'Replaced route: ${oldRoute?.settings.name} with ${newRoute?.settings.name}',
    );
  }
}
