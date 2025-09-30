import 'package:meenakshitrading/core/presentation/models/banner_data.dart';
import 'package:meenakshitrading/core/presentation/models/brand_data.dart';
import 'package:meenakshitrading/core/presentation/models/cart_response.dart';
import 'package:meenakshitrading/core/presentation/models/category_data.dart';
import 'package:meenakshitrading/core/presentation/models/notification_data.dart';
import 'package:meenakshitrading/core/presentation/models/order_data/order_data.dart';
import 'package:meenakshitrading/core/presentation/models/product_data.dart';
import 'package:meenakshitrading/core/presentation/models/retailer_address_data.dart';
import 'package:meenakshitrading/core/presentation/models/retailer_data.dart';
import 'package:meenakshitrading/core/presentation/models/sub_category_data.dart';

import '../../presentation/models/material_data.dart';
import '../../presentation/models/paginated_response.dart';

abstract class ProductRepository {
  Future<PaginatedResponse<ProductData>> getAllProducts({queryParams});

  Future<ProductData?> getProductDetail({required productId});

  Future<List<ProductData>> getBestSellingProducts();
  Future<List<ProductData>> getFeaturedProducts();
  Future<PaginatedResponse<CategoryData>> getAllCategories({
    int page = 1,
    int limit = 10,
  });
  Future<List<MaterialData>> getAllMaterials();
  Future<List<SubCategoryData>> getSubCategories({required int categoryId});
  Future<List<BrandData>> getAllBrands();
  Future<OrderData?> createOrder({payload});
  Future<PaginatedResponse<OrderData>> getAllOrders({
    int page = 1,
    int limit = 10,
  });

  Future<OrderData?> getOrderDetail({required orderId});

  Future<CartResponse> getCartList();
  Future<bool> updateCartItem({required payload, required cartItemId});
  Future<bool> addToCart({required payload});
  Future<bool> deleteCartItem({required cartItemId});

  Future<List<RetailerData>> getRetailerList();
  Future<List<RetailerAddressData>> getRetailerAddress({required retailerId});
  Future<bool> addRetailerAddress({required retailerId, required payload});
  Future<bool> deleteAddress({required addressId});

  Future<List<BannerData>> getAllBanners({int page = 1, int limit = 25});

  Future<PaginatedResponse<NotificationData>> getAllNotifications({
    int page = 1,
    int limit = 10,
  });
  Future<bool> readNotification({required notificationId});
}
