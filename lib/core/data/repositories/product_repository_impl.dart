import 'package:meenakshitrading/core/data/datasource/product_data_source.dart';
import 'package:meenakshitrading/core/domain/repositories/product_repository.dart';
import 'package:meenakshitrading/core/presentation/models/banner_data.dart';
import 'package:meenakshitrading/core/presentation/models/brand_data.dart';
import 'package:meenakshitrading/core/presentation/models/cart_response.dart';
import 'package:meenakshitrading/core/presentation/models/category_data.dart';
import 'package:meenakshitrading/core/presentation/models/material_data.dart';
import 'package:meenakshitrading/core/presentation/models/notification_data.dart';
import 'package:meenakshitrading/core/presentation/models/order_data/order_data.dart';
import 'package:meenakshitrading/core/presentation/models/product_data.dart';
import 'package:meenakshitrading/core/presentation/models/retailer_address_data.dart';
import 'package:meenakshitrading/core/presentation/models/retailer_data.dart';
import 'package:meenakshitrading/core/presentation/models/sub_category_data.dart';
import 'package:meenakshitrading/shared/utility/ui_utils.dart';

import '../../../shared/utility/utils.dart';
import '../../presentation/models/paginated_response.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductDataSource _dataSource;
  ProductRepositoryImpl(this._dataSource);

  @override
  Future<PaginatedResponse<ProductData>> getAllProducts({queryParams}) async {
    return await handleExceptions(() async {
          final response = await _dataSource.getAllProducts(
            queryParams: queryParams,
          );
          return response.fold(
            (exception) => PaginatedResponse<ProductData>(
              items: const [],
              page: 1,
              totalPages: 1,
              totalRecords: 0,
            ),
            (result) {
              if (result.status) {
                return PaginatedResponse<ProductData>.fromMap(
                  result.data as Map<String, dynamic>,
                  listKey: 'products',
                  fromMap: (m) => ProductData.fromMap(m),
                );
              }
              return PaginatedResponse<ProductData>(
                items: const [],
                page: 1,
                totalPages: 1,
                totalRecords: 0,
              );
            },
          );
        }) ??
        PaginatedResponse<ProductData>(
          items: const [],
          page: 1,
          totalPages: 1,
          totalRecords: 0,
        );
  }

  // @override
  // Future<List<ProductData>> getAllProducts({queryParams}) async {
  //   return await handleExceptions(() async {
  //         final response = await _dataSource.getAllProducts(
  //           queryParams: queryParams,
  //         );
  //         return response.fold(
  //           (exception) {
  //             return List<ProductData>.empty();
  //           },
  //           (result) {
  //             if (result.status) {
  //               final data = (result.data as List)
  //                   .map((e) => ProductData.fromMap(e))
  //                   .toList();
  //               return data;
  //             } else {
  //               return List<ProductData>.empty();
  //             }
  //           },
  //         );
  //       }) ??
  //       List<ProductData>.empty();
  // }

  // @override
  // Future<List<CategoryData>> getAllCategories({
  //   int page = 1,
  //   int limit = 10,
  // }) async {
  //   return await handleExceptions(() async {
  //         final response = await _dataSource.getAllCategories(
  //           page: page,
  //           limit: limit,
  //         );
  //         return response.fold(
  //           (exception) {
  //             return List<CategoryData>.empty();
  //           },
  //           (result) {
  //             if (result.status) {
  //               final data = (result.data['categories'] as List)
  //                   .map((e) => CategoryData.fromMap(e))
  //                   .toList();
  //               return data;
  //             } else {
  //               return List<CategoryData>.empty();
  //             }
  //           },
  //         );
  //       }) ??
  //       List<CategoryData>.empty();
  // }

  @override
  Future<PaginatedResponse<CategoryData>> getAllCategories({
    int page = 1,
    int limit = 10,
  }) async {
    return await handleExceptions(() async {
          final response = await _dataSource.getAllCategories(
            page: page,
            limit: limit,
          );
          return response.fold(
            (exception) => PaginatedResponse<CategoryData>(
              items: const [],
              page: 1,
              totalPages: 1,
              totalRecords: 0,
            ),
            (result) {
              if (result.status) {
                return PaginatedResponse<CategoryData>.fromMap(
                  result.data as Map<String, dynamic>,
                  listKey: 'categories',
                  fromMap: (m) => CategoryData.fromMap(m),
                );
              }
              return PaginatedResponse<CategoryData>(
                items: const [],
                page: 1,
                totalPages: 1,
                totalRecords: 0,
              );
            },
          );
        }) ??
        PaginatedResponse<CategoryData>(
          items: const [],
          page: 1,
          totalPages: 1,
          totalRecords: 0,
        );
  }

  @override
  Future<List<MaterialData>> getAllMaterials() async {
    return await handleExceptions(() async {
          final response = await _dataSource.getAllMaterials();
          return response.fold(
            (exception) {
              return List<MaterialData>.empty();
            },
            (result) {
              if (result.status) {
                final data = (result.data['materials'] as List)
                    .map((e) => MaterialData.fromMap(e))
                    .toList();
                return data;
              } else {
                return List<MaterialData>.empty();
              }
            },
          );
        }) ??
        List<MaterialData>.empty();
  }

  @override
  Future<List<SubCategoryData>> getSubCategories({
    required int categoryId,
  }) async {
    return await handleExceptions(() async {
          final response = await _dataSource.getSubCategories(
            categoryId: categoryId,
          );
          return response.fold(
            (exception) {
              return List<SubCategoryData>.empty();
            },
            (result) {
              if (result.status) {
                final data = (result.data['result'] as List)
                    .map((e) => SubCategoryData.fromMap(e))
                    .toList();
                return data;
              } else {
                return List<SubCategoryData>.empty();
              }
            },
          );
        }) ??
        List<SubCategoryData>.empty();
  }

  @override
  Future<List<ProductData>> getBestSellingProducts() async {
    return await handleExceptions(() async {
          final response = await _dataSource.getBestSellingProducts();
          return response.fold(
            (exception) {
              return List<ProductData>.empty();
            },
            (result) {
              if (result.status) {
                final data = (result.data['products'] as List)
                    .map((e) => ProductData.fromMap(e))
                    .toList();
                return data;
              } else {
                return List<ProductData>.empty();
              }
            },
          );
        }) ??
        List<ProductData>.empty();
  }

  @override
  Future<List<ProductData>> getFeaturedProducts() async {
    return await handleExceptions(() async {
          final response = await _dataSource.getFeaturedProducts();
          return response.fold(
            (exception) {
              return List<ProductData>.empty();
            },
            (result) {
              if (result.status) {
                final data = (result.data['products'] as List)
                    .map((e) => ProductData.fromMap(e))
                    .toList();
                return data;
              } else {
                return List<ProductData>.empty();
              }
            },
          );
        }) ??
        List<ProductData>.empty();
  }

  @override
  Future<List<BrandData>> getAllBrands() async {
    return await handleExceptions(() async {
          final response = await _dataSource.getAllBrands();
          return response.fold(
            (exception) {
              return List<BrandData>.empty();
            },
            (result) {
              if (result.status) {
                final data = (result.data['brands'] as List)
                    .map((e) => BrandData.fromMap(e))
                    .toList();
                return data;
              } else {
                return List<BrandData>.empty();
              }
            },
          );
        }) ??
        List<BrandData>.empty();
  }

  @override
  Future<OrderData?> createOrder({payload}) async {
    return await handleExceptions(() async {
      final response = await _dataSource.createOrder(payload);
      return response.fold(
        (exception) {
          showToast(exception.message);
          return null;
        },
        (result) async {
          if (result.status) {
            final data = OrderData.fromMap(result.data);
            if (data.orderId != null) {
              return data;
            }
            showToast(
              "Failed to create an order, please try again. If problem persist then please contact support.",
            );
            return null;
          } else {
            showToast(
              "Failed to create an order, please try again. If problem persist then please contact support.",
            );
            return null;
          }
        },
      );
    });
  }

  @override
  Future<PaginatedResponse<OrderData>> getAllOrders({
    int page = 1,
    int limit = 10,
  }) async {
    return await handleExceptions(() async {
          final response = await _dataSource.getAllOrders(
            page: page,
            limit: limit,
          );
          return response.fold(
            (exception) => PaginatedResponse<OrderData>(
              items: const [],
              page: 1,
              totalPages: 1,
              totalRecords: 0,
            ),
            (result) {
              if (result.status) {
                return PaginatedResponse<OrderData>.fromMap(
                  result.data as Map<String, dynamic>,
                  listKey: 'orders',
                  fromMap: (m) => OrderData.fromMap(m),
                );
              }
              return PaginatedResponse<OrderData>(
                items: const [],
                page: 1,
                totalPages: 1,
                totalRecords: 0,
              );
            },
          );
        }) ??
        PaginatedResponse<OrderData>(
          items: const [],
          page: 1,
          totalPages: 1,
          totalRecords: 0,
        );
  }

  @override
  Future<OrderData?> getOrderDetail({required orderId}) async {
    return await handleExceptions(() async {
      final response = await _dataSource.getOrderDetail(orderId: orderId);
      return response.fold(
        (exception) {
          return null;
        },
        (result) {
          if (result.status) {
            final data = OrderData.fromMap(result.data['order']);
            return data;
          } else {
            return null;
          }
        },
      );
    });
  }

  @override
  Future<PaginatedResponse<NotificationData>> getAllNotifications({
    int page = 1,
    int limit = 10,
  }) async {
    return await handleExceptions(() async {
          final response = await _dataSource.getAllNotifications(
            page: page,
            limit: limit,
          );
          return response.fold(
            (exception) => PaginatedResponse<NotificationData>(
              items: const [],
              page: 1,
              totalPages: 1,
              totalRecords: 0,
            ),
            (result) {
              if (result.status) {
                return PaginatedResponse<NotificationData>.fromMap(
                  result.data as Map<String, dynamic>,
                  listKey: 'notifications',
                  fromMap: (m) => NotificationData.fromMap(m),
                );
              }
              return PaginatedResponse<NotificationData>(
                items: const [],
                page: 1,
                totalPages: 1,
                totalRecords: 0,
              );
            },
          );
        }) ??
        PaginatedResponse<NotificationData>(
          items: const [],
          page: 1,
          totalPages: 1,
          totalRecords: 0,
        );
  }

  @override
  Future<bool> readNotification({required notificationId}) async {
    final response = await _dataSource.readNotification(
      notificationId: notificationId,
    );
    return response.fold(
      (e) {
        return false;
      },
      (result) {
        if (result.status) {
          return true;
        } else {
          return false;
        }
      },
    );
  }

  @override
  Future<bool> addToCart({required payload}) async {
    final response = await _dataSource.addToCart(payload);
    return response.fold(
      (e) {
        showToast(e.message);
        return false;
      },
      (result) {
        if (result.status) {
          showToast(result.message);
          return true;
        } else {
          showToast("Failed to add item to the cart");
          return false;
        }
      },
    );
  }

  @override
  Future<bool> deleteCartItem({required cartItemId}) async {
    final response = await _dataSource.deleteCartItem(cartItemId);
    return response.fold(
      (e) {
        showToast(e.message);
        return false;
      },
      (result) {
        if (result.status) {
          return true;
        } else {
          showToast("Failed to delete cart item");
          return false;
        }
      },
    );
  }

  @override
  Future<CartResponse> getCartList() async {
    return await handleExceptions(() async {
          final response = await _dataSource.getCartList();
          return response.fold(
            (exception) => CartResponse(
              cartItems: const [],
              totalAmount: 0,
              totalItems: 0,
            ),
            (result) {
              if (result.status) {
                return CartResponse.fromMap(result.data);
              }
              return CartResponse(
                cartItems: const [],
                totalAmount: 0,
                totalItems: 0,
              );
            },
          );
        }) ??
        CartResponse(cartItems: const [], totalAmount: 0, totalItems: 0);
  }

  @override
  Future<bool> updateCartItem({required payload, required cartItemId}) async {
    final response = await _dataSource.updateCartItem(payload, cartItemId);
    return response.fold(
      (e) {
        showToast(e.message);
        return false;
      },
      (result) {
        if (result.status) {
          showToast(result.message);
          return true;
        } else {
          showToast("Failed to update cart item");
          return false;
        }
      },
    );
  }

  @override
  Future<List<RetailerData>> getRetailerList() async {
    return await handleExceptions(() async {
          final response = await _dataSource.getRetailerList();
          return response.fold(
            (exception) {
              return List<RetailerData>.empty();
            },
            (result) {
              if (result.status) {
                final data = (result.data['data'] as List)
                    .map((e) => RetailerData.fromMap(e))
                    .toList();
                return data;
              } else {
                return List<RetailerData>.empty();
              }
            },
          );
        }) ??
        List<RetailerData>.empty();
  }

  @override
  Future<List<RetailerAddressData>> getRetailerAddress({
    required retailerId,
  }) async {
    return await handleExceptions(() async {
          final response = await _dataSource.getRetailerAddress(
            retailerId: retailerId,
          );
          return response.fold(
            (exception) {
              return List<RetailerAddressData>.empty();
            },
            (result) {
              if (result.status) {
                final data = (result.data['data'] as List)
                    .map((e) => RetailerAddressData.fromMap(e))
                    .toList();
                return data;
              } else {
                return List<RetailerAddressData>.empty();
              }
            },
          );
        }) ??
        List<RetailerAddressData>.empty();
  }

  @override
  Future<bool> addRetailerAddress({
    required retailerId,
    required payload,
  }) async {
    final response = await _dataSource.addRetailerAddress(
      retailerId: retailerId,
      payload: payload,
    );
    return response.fold(
      (e) {
        showToast(e.message);
        return false;
      },
      (result) {
        if (result.status) {
          showToast(result.message);
          return true;
        } else {
          showToast("Failed to add the address");
          return false;
        }
      },
    );
  }

  @override
  Future<List<BannerData>> getAllBanners({int page = 1, int limit = 25}) async {
    return await handleExceptions(() async {
          final response = await _dataSource.getAllBanners(
            page: page,
            limit: limit,
          );
          return response.fold(
            (exception) {
              return List<BannerData>.empty();
            },
            (result) {
              if (result.status) {
                final data = (result.data['banners'] as List)
                    .map((e) => BannerData.fromMap(e))
                    .toList();
                return data;
              } else {
                return List<BannerData>.empty();
              }
            },
          );
        }) ??
        List<BannerData>.empty();
  }

  @override
  Future<ProductData?> getProductDetail({required productId}) async {
    return await handleExceptions(() async {
      final response = await _dataSource.getProductDetail(productId);
      return response.fold(
        (exception) {
          return null;
        },
        (result) {
          if (result.status) {
            final data = ProductData.fromMap(result.data);
            return data;
          } else {
            return null;
          }
        },
      );
    });
  }

  @override
  Future<bool> deleteAddress({required addressId}) async {
    final response = await _dataSource.deleteAddress(addressId: addressId);
    return response.fold(
      (e) {
        showToast(e.message);
        return false;
      },
      (result) {
        if (result.status) {
          showToast(result.message);
          return true;
        } else {
          showToast("Failed to delete the address");
          return false;
        }
      },
    );
  }
}
