import 'package:bakulfresh/model/categoriesAndProducts/categories_and_products_response.dart';
import 'package:bakulfresh/model/checkoutProducts/checkout_products_response.dart';
import 'package:bakulfresh/model/supplyChain/add_to_cart_response.dart';
import 'package:bakulfresh/model/supplyChain/cart_list_response.dart';
import 'package:bakulfresh/model/supplyChain/remove_from_cart_response.dart';

import '../../model/home/home_response.dart';
import '../../model/products/product_response.dart';

abstract class CategoryState{}

class Done extends CategoryState {}

class RefreshCategory extends CategoryState {}

class LoadingCategory extends CategoryState {}
class ErrorCategory extends CategoryState {}
class SuccessCategory extends CategoryState {
  final CategoriesAndProducts categoriesAndProducts;
  SuccessCategory({required this.categoriesAndProducts});
}


class ErrorAddFCategory extends CategoryState {}
class SuccessAddFCategory extends CategoryState {
  final AddToCartResponse addToCartResponse;
  SuccessAddFCategory({required this.addToCartResponse});
}


class ErrorRemoveFCategory extends CategoryState {}
class SuccessRemoveFCategory extends CategoryState {
  final RemoveFromCartResponse removeFromCartResponse;
  SuccessRemoveFCategory({required this.removeFromCartResponse});
}


class ErrorCartListFCategory extends CategoryState {}
class SuccessCartListFCategory extends CategoryState {
  final CartListResponse cartListResponse;
  SuccessCartListFCategory({required this.cartListResponse});
}


class ErrorCartSearchCategory extends CategoryState {}
class SuccessCartSearchCategory extends CategoryState {
  final CategoriesAndProducts categoriesAndProducts;
  SuccessCartSearchCategory({required this.categoriesAndProducts});
}


class ErrorCheckoutProducts extends CategoryState {}
class SuccessCheckoutProducts extends CategoryState {
  final CheckoutProductResponse checkoutProductResponse;
  SuccessCheckoutProducts({required this.checkoutProductResponse});
}
