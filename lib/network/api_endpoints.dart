

class ApiEndPoints{

  static const String REGISTER = "api/register";
  static const String VERIFY_OTP = "api/otp/verify";
  static const String RESEND_OTP = "api/otp/resend";
  static const String TERMS = "api/terms-and-conditions";
  static const String PRIVACY = "api/privacy-policy";
  static const String PRODUCTS_DAILY = "api/products/{type}";
  static const String CATEGORIES_AND_PRODUCTS = "api/v1/products";
  static const String HOME = "api/v1/home";
  static const String FAQS = "api/faqs";
  static const String LIST_BUILDINGS = "api/location/buildings";
  static const String LIST_AREAS = "/api/location/areas";
  static const String UPLOAD_FILE = "/api/upload";
  static const String CREATE_ADDRESS = "api/location/address";
  static const String MEMBERSHIP = "api/v2/packages";
  static const String BUY_SUBSCRIPTION = "api/package/{uuid}/purchase";
  static const String ADD_TO_CART = "/api/orders/cart";
  static const String REMOVE_FROM_CART = "/api/orders/cart";
  static const String LIST_CART = "/api/orders/cart";
  static const String PRICE_DETAIL = "/api/orders/price-detail";
  static const String PLACE_ORDER = "api/orders/place-order";
  static const String GET_WALLET = "api/transactions";
  static const String GET_ORDER = "api/orders";
  static const String CANCEL_ORDER = "/api/orders/{uuid}/cancel-order";
  static const String APPLY_PROMOTIONS = "api/promotions/apply";
  static const String REMOVE_PROMOTIONS = "api/promotions/remove";
  //static const String PAYMENT_STATUS = "api/orders/{paymentId}/payment-status";
  static const String WALLET_DEPOSIT = "api/wallet/deposit";
  static const String FEEDBACK = "/api/orders/feedback";
  static const String MEMBERSHIP_COPOUN_APPLY = "/api/membership/promotions/apply";
  static const String MEMBERSHIP_HISTORY_API = "/api/packages/memberships";
  static const String CHECKOUT_PRODUCTS = "/api/checkout_products";
  static const String REWARDS = "/api/coin/transactions";
  static const String RAZORPAY_PAYMENT_STATUS = "/api/orders/razorpay_payment_status";
  static const String RAZORPAY_UPDATE_PAYMENT_STATUS = "/api/orders/update_payments";
  //static const String UPDATE_RAZORPAY_ORDER_STATUS = "/api/orders/update_razorpay_order_status";

}