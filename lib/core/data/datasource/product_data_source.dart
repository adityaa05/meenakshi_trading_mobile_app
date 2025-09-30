import 'package:dartz/dartz.dart';
import 'package:meenakshitrading/configs/api_endpoints.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';

import '../../../configs/app_configs.dart';
import '../../../shared/data/remote/network_service.dart';
import '../../../shared/domain/models/response.dart';
import '../../../shared/exceptions/http_exception.dart';

class ProductDataSource {
  final NetworkService _networkService;
  ProductDataSource(this._networkService);

  Future<Either<AppException, Response>> getAllProducts({
    Map<String, dynamic>? queryParams,
  }) async {
    // 🔹 Handle query params properly
    String url = "${ApiEndpoints.products}/filter";
    if (queryParams != null && queryParams.isNotEmpty) {
      final queryString = queryParams.entries
          .where((e) => e.value != null && e.value.toString().isNotEmpty)
          .map(
            (e) =>
                "${Uri.encodeQueryComponent(e.key)}=${Uri.encodeQueryComponent(e.value.toString())}",
          )
          .join("&");

      url = "$url?$queryString";
    }
    final response = await _networkService.apiRequest(
      ApiRequest.apiGet,
      url,
      isAuthorization: true,
    );
    return response;
  }

  Future<Either<AppException, Response>> getProductDetail(productId) async {
    final response = await _networkService.apiRequest(
      ApiRequest.apiGet,
      sprintf(ApiEndpoints.productDetail, [productId]),
      isAuthorization: true,
    );
    return response;
  }

  Future<Either<AppException, Response>> getBestSellingProducts() async {
    final response = await _networkService.apiRequest(
      ApiRequest.apiGet,
      '${ApiEndpoints.bestSellingProducts}?page=1&limit=20',
      isAuthorization: true,
    );
    return response;
  }

  Future<Either<AppException, Response>> getFeaturedProducts() async {
    final response = await _networkService.apiRequest(
      ApiRequest.apiGet,
      '${ApiEndpoints.featuredProducts}?page=1&limit=20',
      isAuthorization: true,
    );
    return response;
  }

  Future<Either<AppException, Response>> getAllMaterials() async {
    final response = await _networkService.apiRequest(
      ApiRequest.apiGet,
      '${ApiEndpoints.materials}?page=1&limit=25',
      isAuthorization: true,
    );
    return response;
  }

  Future<Either<AppException, Response>> getAllCategories({
    required int page,
    required int limit,
  }) async {
    final response = await _networkService.apiRequest(
      ApiRequest.apiGet,
      '${ApiEndpoints.categories}?page=$page&limit=$limit',
      isAuthorization: true,
    );
    return response;
  }

  Future<Either<AppException, Response>> getAllBanners({
    required int page,
    required int limit,
  }) async {
    final response = await _networkService.apiRequest(
      ApiRequest.apiGet,
      '${ApiEndpoints.banners}?page=$page&limit=$limit',
      isAuthorization: true,
    );
    return response;
  }

  Future<Either<AppException, Response>> getSubCategories({
    required int categoryId,
  }) async {
    final response = await _networkService.apiRequest(
      ApiRequest.apiGet,
      sprintf(ApiEndpoints.subCategories, [categoryId]),
      isAuthorization: true,
    );
    return response;
  }

  Future<Either<AppException, Response>> getAllBrands() async {
    final response = await _networkService.apiRequest(
      ApiRequest.apiGet,
      ApiEndpoints.brands,
      isAuthorization: true,
    );
    return response;
  }

  Future<Either<AppException, Response>> createOrder(payload) async {
    final response = await _networkService.apiRequest(
      ApiRequest.apiPost,
      ApiEndpoints.order,
      isAuthorization: true,
      body: payload,
    );
    return response;
  }

  Future<Either<AppException, Response>> getAllOrders({page, limit}) async {
    final response = await _networkService.apiRequest(
      ApiRequest.apiGet,
      '${ApiEndpoints.myOrders}?page=$page&limit=$limit',
      isAuthorization: true,
    );
    return response;
  }

  Future<Either<AppException, Response>> getOrderDetail({orderId}) async {
    final response = await _networkService.apiRequest(
      ApiRequest.apiGet,
      sprintf(ApiEndpoints.orderDetail, [orderId]),
      isAuthorization: true,
    );
    return response;
  }

  Future<Either<AppException, Response>> getAllNotifications({
    required int page,
    required int limit,
  }) async {
    final response = await _networkService.apiRequest(
      ApiRequest.apiGet,
      '${ApiEndpoints.notifications}?page=$page&limit=$limit',
      isAuthorization: true,
    );
    return response;
  }

  Future<Either<AppException, Response>> readNotification({
    required int notificationId,
  }) async {
    final response = await _networkService.apiRequest(
      ApiRequest.apiPut,
      sprintf(ApiEndpoints.readNotifications, [notificationId]),
      isAuthorization: true,
    );
    return response;
  }

  //CART CRUD
  Future<Either<AppException, Response>> addToCart(payload) async {
    final response = await _networkService.apiRequest(
      ApiRequest.apiPost,
      ApiEndpoints.cartCrud,
      isAuthorization: true,
      body: payload,
    );
    return response;
  }

  Future<Either<AppException, Response>> updateCartItem(
    payload,
    cartItemId,
  ) async {
    final response = await _networkService.apiRequest(
      ApiRequest.apiPut,
      "${ApiEndpoints.cartCrud}$cartItemId",
      isAuthorization: true,
      body: payload,
    );
    return response;
  }

  Future<Either<AppException, Response>> deleteCartItem(cartItemId) async {
    final response = await _networkService.apiRequest(
      ApiRequest.apiDelete,
      "${ApiEndpoints.cartCrud}$cartItemId",
      isAuthorization: true,
    );
    return response;
  }

  Future<Either<AppException, Response>> getCartList() async {
    final response = await _networkService.apiRequest(
      ApiRequest.apiGet,
      ApiEndpoints.cartCrud,
      isAuthorization: true,
    );
    return response;
  }

  Future<Either<AppException, Response>> addRetailerAddress({
    retailerId,
    payload,
  }) async {
    final response = await _networkService.apiRequest(
      ApiRequest.apiPost,
      sprintf(ApiEndpoints.retailerAddress, [retailerId]),
      isAuthorization: true,
      body: payload,
    );
    return response;
  }

  Future<Either<AppException, Response>> deleteAddress({addressId}) async {
    final response = await _networkService.apiRequest(
      ApiRequest.apiDelete,
      sprintf(ApiEndpoints.deleteAddress, [addressId]),
      isAuthorization: true,
    );
    return response;
  }

  Future<Either<AppException, Response>> getRetailerAddress({
    retailerId,
  }) async {
    final response = await _networkService.apiRequest(
      ApiRequest.apiGet,
      sprintf(ApiEndpoints.retailerAddress, [retailerId]),
      isAuthorization: true,
    );
    return response;
  }

  Future<Either<AppException, Response>> getRetailerList() async {
    final response = await _networkService.apiRequest(
      ApiRequest.apiGet,
      ApiEndpoints.myRetailers,
      isAuthorization: true,
    );
    return response;
  }
}
