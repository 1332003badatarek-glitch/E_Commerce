class ApiConstants {
  ApiConstants._();

  // Base URL الأساسي
  static const String baseUrl = 'https://ecommerce.routemisr.com/';

  // ==================== Keys & Tokens ====================
  // ده المفتاح اللي بنبعته في الـ Header زي ما شوفت في بوستمان
  static const String tokenHeaderKey = 'token';

  // ده المفتاح اللي بنخزن ونقرا بيه الـ Token من الـ Secure Storage
  // static const String accessToken = 'accessToken';

  // ==================== Authentication & Users ====================
  static const String signup = 'api/v1/auth/signup';
  static const String signin = 'api/v1/auth/signin';
  static const String forgotPassword = 'api/v1/auth/forgotPasswords';
  static const String verifyResetCode = 'api/v1/auth/verifyResetCode';
  static const String resetPassword = 'api/v1/auth/resetPassword';
  static const String verifyToken = 'api/v1/auth/verifyToken';

  static const String updateMyPassword = 'api/v1/users/changeMyPassword';
  static const String updateMe = 'api/v1/users/updateMe';
  static const String getAllUsers = 'api/v1/users';

  // ==================== Categories & SubCategories ====================
  static const String categories = 'api/v1/categories';
  static const String subCategories = 'api/v1/subcategories';

  // (لتحديد سَب كاتجوري تحت كاتجوري معين: api/v1/categories/{categoryId}/subcategories)
  static String categorySubcategories(String categoryId) =>
      'api/v1/categories/$categoryId/subcategories';
  static String specificCategory(String categoryId) =>
      'api/v1/categories/$categoryId';

  // ==================== Brands ====================
  static const String brands = 'api/v1/brands';
  static String specificBrand(String brandId) => 'api/v1/brands/$brandId';

  // ==================== Products ====================
  static const String products = 'api/v1/products';
  static String specificProduct(String productId) =>
      'api/v1/products/$productId';

  // ==================== Cart (v2) ====================
  static const String cartV2 = 'api/v2/cart';
  static String updateCartQuantityV2(String productId) =>
      'api/v2/cart/$productId';
  static const String applyCouponV2 = 'api/v2/cart/applyCoupon';

  // ==================== Cart (v1 - احتياطي) ====================
  static const String cartV1 = 'api/v1/cart';
  static String updateCartQuantityV1(String productId) =>
      'api/v1/cart/$productId';

  // ==================== Wishlist ====================
  static const String wishlist = 'api/v1/wishlist';
  static String removeWishlist(String productId) =>
      'api/v1/wishlist/$productId';

  // ==================== User Addresses ====================
  static const String addresses = 'api/v1/addresses';
  static String specificAddress(String addressId) =>
      'api/v1/addresses/$addressId';

  // ==================== Reviews ====================
  static const String reviews = 'api/v1/reviews';
  static String productReviews(String productId) =>
      'api/v1/products/$productId/reviews';
  static String specificReview(String reviewId) => 'api/v1/reviews/$reviewId';

  // ==================== Orders ====================
  static const String orders = 'api/v1/orders';
  static const String createCashOrderV2 =
      'api/v2/orders'; // مضاف مع الـ cartId في النهاية
  static String createCheckoutSession(String cartId) =>
      'api/v1/orders/checkout-session/$cartId';
  static String userOrders(String userId) => 'api/v1/orders/user/$userId';
}
