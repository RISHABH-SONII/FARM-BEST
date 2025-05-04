import 'package:bakulfresh/model/categoriesAndProducts/categories_and_products_response.dart';
import 'package:bakulfresh/model/supplyChain/add_to_cart_request.dart';
import 'package:bakulfresh/repository/IProductsRepository.dart';
import 'package:bakulfresh/ui/category/category_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../utils/common.dart';
import '../../utils/mixpanel_controller.dart';

class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit({required this.productsRepository})
      : super(LoadingCategory()) {}

  final IProductsRepository productsRepository;

  /*getProducts(String type) async {
    Common.showLoader();
    try {
      final productsData = await productsRepository.getProducts(type.toLowerCase());
      Common.hideLoader();
      if (productsData != null) {
        emit(SuccessCategory( productsResponse: productsData));
      } else {
        emit(ErrorCategory());
      }
    }catch(e){
      print(e);
      emit(ErrorCategory());
    }
  }*/

  emitRefresh() {
    emit(RefreshCategory());
  }

  emitSuccess(CategoriesAndProducts products) {
    emit(SuccessCategory(categoriesAndProducts: products));
  }

  getCategoriesAndProducts() async {
    Common.showLoader();
    try {
      final productsData = await productsRepository.getCategoriesAndProducts();
      Common.hideLoader();
      if (productsData != null) {
        //Future.delayed(const Duration(seconds: 1), () {
        emit(SuccessCategory(categoriesAndProducts: productsData));
        //});
      } else {
        emit(ErrorCategory());
      }
    } catch (e) {
      print(e);
      emit(ErrorCategory());
    }
  }

  addToCart(AddToCartRequest addToCartRequest) async {
    Common.showLoader();
    try {
      final data = await productsRepository.addToCart(addToCartRequest);
      Common.hideLoader();
      if (data != null) {
        emit(SuccessAddFCategory(addToCartResponse: data));
      } else {
        emit(ErrorAddFCategory());
      }
    } catch (e) {
      print(e);
      emit(ErrorAddFCategory());
    }
  }

  removeFromCart(AddToCartRequest addToCartRequest) async {
    Common.showLoader();
    try {
      final data = await productsRepository.removeFromCart(addToCartRequest);
      Common.hideLoader();
      if (data != null) {
        emit(SuccessRemoveFCategory(removeFromCartResponse: data));
      } else {
        emit(ErrorRemoveFCategory());
      }
    } catch (e) {
      print(e);
      emit(ErrorRemoveFCategory());
    }
  }

  getCartList() async {
    Common.showLoader();
    try {
      final data = await productsRepository.getCartList();
      Common.hideLoader();
      if (data != null) {
        emit(SuccessCartListFCategory(cartListResponse: data));
        //emit(RefreshCategory());
      } else {
        emit(ErrorCartListFCategory());
      }
    } catch (e) {
      print(e);
      emit(ErrorCartListFCategory());
    }
  }

  searchCategories(String? query) async {
    Common.showLoader();
    try {
      final data = await productsRepository.searchCategories(query);
      Common.hideLoader();
      if (data != null) {
        emit(SuccessCartSearchCategory(categoriesAndProducts: data));
      } else {
        emit(ErrorCartSearchCategory());
      }
    } catch (e) {
      print(e);
      emit(ErrorCartSearchCategory());
    }
  }

  getCheckoutProducts() async {
    Common.showLoader();
    try {
      final productsData = await productsRepository.getCheckoutProducts();
      Common.hideLoader();
      if (productsData != null) {
        emit(SuccessCheckoutProducts(checkoutProductResponse: productsData));
      } else {
        emit(ErrorCheckoutProducts());
      }
    }catch(e){
      print(e);
      emit(ErrorCategory());
    }
  }

}
