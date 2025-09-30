import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meenakshitrading/core/data/datasource/product_data_source.dart';
import 'package:meenakshitrading/core/presentation/providers/home_notifier.dart';
import 'package:meenakshitrading/core/presentation/providers/order_notifier.dart';
import 'package:meenakshitrading/core/presentation/providers/retailer_address_notifier.dart';

import '../../../shared/data/remote/network_service.dart';
import '../../../shared/domain/models/pagination_state.dart';
import '../../../shared/domain/providers/dio_network_service_provider.dart';
import '../../data/repositories/product_repository_impl.dart';
import '../../presentation/models/category_ui_model.dart';
import '../../presentation/models/notification_data.dart';
import '../../presentation/models/product_data.dart';
import '../../presentation/providers/banner_notifier.dart';
import '../../presentation/providers/cart_notifier.dart';
import '../../presentation/providers/category_notifier.dart';
import '../../presentation/providers/checkout_notifier.dart';
import '../../presentation/providers/create_order_notifier.dart';
import '../../presentation/providers/dashboard_notifier.dart';
import '../../presentation/providers/notification_notifier.dart';
import '../../presentation/providers/product_detail_notifier.dart';
import '../../presentation/providers/product_search_notifier.dart';
import '../repositories/product_repository.dart';

final _productDataSourceProvider = Provider.family
    .autoDispose<ProductDataSource, NetworkService>(
      (_, networkService) => ProductDataSource(networkService),
    );

final _productRepositoryProvider = Provider.autoDispose<ProductRepository>((
  ref,
) {
  final NetworkService networkService = ref.watch(networkServiceProvider);

  final ProductDataSource remoteDataSource = ref.watch(
    _productDataSourceProvider(networkService),
  );

  return ProductRepositoryImpl(remoteDataSource);
});

final categoryProvider =
    StateNotifierProvider.autoDispose<
      CategoryNotifier,
      PaginationState<List<CategoryUIModel>>
    >((ref) => CategoryNotifier(ref.watch(_productRepositoryProvider)));

// final allProductProvider =
//     StateNotifierProvider.autoDispose<
//       ProductNotifier,
//       PaginationState<List<ProductData>>
//     >((ref) => ProductNotifier(ref.watch(_productRepositoryProvider)));

final dashboardProductProvider =
    ChangeNotifierProvider.autoDispose<HomeNotifier>(
      (ref) => HomeNotifier(ref.watch(_productRepositoryProvider)),
    );

final productSearchProvider =
    ChangeNotifierProvider.autoDispose<ProductSearchNotifier>((ref) {
      final repo = ref.watch(_productRepositoryProvider); // adapt provider name
      return ProductSearchNotifier(repo);
    });

final dashboardProvider = ChangeNotifierProvider.autoDispose(
  (ref) => DashboardNotifier(),
);

final createOrderProvider =
    ChangeNotifierProvider.autoDispose<CreateOrderNotifier>((ref) {
      return CreateOrderNotifier(ref.watch(_productRepositoryProvider), ref);
    });

final orderProvider = ChangeNotifierProvider.autoDispose<OrdersNotifier>((ref) {
  return OrdersNotifier(ref.watch(_productRepositoryProvider), ref);
});

final checkoutProvider = ChangeNotifierProvider.autoDispose<CheckoutNotifier>((
  ref,
) {
  final repo = ref.watch(_productRepositoryProvider);
  return CheckoutNotifier(repo);
});

final cartProvider = ChangeNotifierProvider<CartNotifier>(
  (ref) => CartNotifier(ref.watch(_productRepositoryProvider)),
);

final notificationProvider =
    StateNotifierProvider.autoDispose<
      NotificationNotifier,
      PaginationState<List<NotificationData>>
    >((ref) {
      final repo = ref.watch(_productRepositoryProvider);
      return NotificationNotifier(repo);
    });

final bannerProvider = ChangeNotifierProvider.autoDispose<BannerNotifier>((
  ref,
) {
  final repo = ref.watch(_productRepositoryProvider);
  return BannerNotifier(repo);
});

final myAddressProvider =
    ChangeNotifierProvider.autoDispose<RetailerAddressNotifier>((ref) {
      final repo = ref.watch(_productRepositoryProvider);
      return RetailerAddressNotifier(repo);
    });

final productDetailProvider =
    StateNotifierProvider.autoDispose<
      ProductDetailNotifier,
      AsyncValue<ProductData>
    >((ref) {
      final repo = ref.watch(_productRepositoryProvider);
      return ProductDetailNotifier(repo);
    });
