///API Endpoints - Where most of the API Endpoints are declared. Along with some old values from the old HSE app
///which will be removed as we go forward.
class ApiEndpoints {
  ApiEndpoints._();

  //header keys
  static const authorizationKey = 'Authorization';
  static const bearerKey = 'Bearer ';
  static const contentTypeKey = 'content-type';
  static const jsonContentType = 'application/json; charset=utf-8';
  static const formDataContentType = 'multipart/form-data; charset=utf-8';

  // response keys (general)
  static const code = 'code';
  static const status = 'status';
  static const error = 'error';

  static const refreshToken = "auth/refresh-token";

  //POST Method
  static const login = "auth/login";
  static const logout = "auth/logout";
  static const forgotPassword = "auth/forgot-password";
  static const register = "clients/register";

  //GET Method
  static const userDetail = "auth/get-user-details";
  static const products = "products";
  static const materials = "meta/materials";
  static const categories = "meta/categories";
  static const brands = "meta/brands?page=1&limit=50";
  static const subCategories =
      "meta/sub-categories/%d?page=1&limit=50"; //%d - Category Id
  static const bestSellingProducts = "products/flags/best_selling_product";
  static const featuredProducts = "products/flags/featured_product";

  static const cartCrud = "cart/";

  static const myRetailers = "assignments/my-retailers";
  static const retailerAddress = "retailers/%d/addresses"; //%d -retailerId
  static const retailerMyAddress = "retailers/my-addresses";
  static const deleteAddress = "retailers/%d"; //%d - Address Id

  static const order = "orders";
  static const myOrders = "orders/my-orders";
  static const orderDetail = "orders/%d"; //%d - Order ID

  static const banners = "meta/banners";

  static const raiseTicker = "support/tickets";

  static const productDetail = "products/%d"; //%d - Product Id

  static const updateProfile = "users/profile";

  static const notifications = "notifications/my";
  static const readNotifications =
      "notifications/%d/read"; //%d - Notification Id
}
