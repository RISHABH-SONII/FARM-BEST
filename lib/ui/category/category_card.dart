import 'dart:ui';

import 'package:bakulfresh/model/supplyChain/add_to_cart_request.dart';
import 'package:bakulfresh/ui/category/starShape/StarContainer.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../model/categoriesAndProducts/categories_and_products_response.dart';
import '../../utils/app_colors.dart';
import '../../utils/common.dart';
import '../../utils/constants.dart';
import '../../utils/font_size.dart';
import '../../utils/mixpanel_controller.dart';
import '../../utils/routes.dart';

class ProductCard extends StatefulWidget {
  bool keepDynamicWidth = true;
  bool? membershipActive;
  final Products? products;
  final bool enableDailyVegCheckbox;
  final ValueChanged<DailyVegData>? onChangedDailyVeg;
  final ValueChanged<AddToCartRequest>? addToCart;
  final ValueChanged<AddToCartRequest>? removeFromCart;

  ProductCard(
      {super.key,
      this.membershipActive,
      required this.onChangedDailyVeg,
      required this.products,
      required this.enableDailyVegCheckbox,
      this.addToCart,
      this.removeFromCart,
      this.keepDynamicWidth = true});

  @override
  State<StatefulWidget> createState() => _ProductCard();
}

class _ProductCard extends State<ProductCard> {
  bool isChecked = false;
  var justAdded;
  String minMaxWeight = "";
  String cutPrice = "";
  String showPrice = "";
  getBoxColor() {
    if (widget.products?.active == true) {
      if (widget.enableDailyVegCheckbox) {
        return AppColors.chineseWhite;
      } else {
        if (widget.products?.category?.toLowerCase() == Constants.daily) {
          return AppColors.greyLight2;
        } else {
          return AppColors.chineseWhite;
        }
      }
    } else {
      return AppColors.greyLight2;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.products?.minWeight != null &&
        widget.products?.maxWeight != null) {
      double minWeight = double.parse(widget.products!.minWeight.toString());
      double maxWeight = double.parse(widget.products!.maxWeight.toString());
      if (minWeight > 0) {
        minMaxWeight =
            "(${minWeight.toStringAsFixed(0)} - ${maxWeight.toStringAsFixed(0)} ${widget.products?.maxWeightUnit})";
      } else {
        minMaxWeight =
            "${maxWeight.toStringAsFixed(0)} ${widget.products?.maxWeightUnit}";
      }
    }
    if (widget.products?.price?.price != null) {
      cutPrice = "₹${widget.products!.price!.marketPrice!.toStringAsFixed(0)}";
    }
    if (widget.products?.price?.marketPrice != null) {
      showPrice = "₹${widget.products!.price!.price!.toStringAsFixed(0)}";
    }
    return InkWell(
      child: Container(
        margin: const EdgeInsets.only(top: 10, right: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          //shape: BoxShape.rectangle,
          border: Border.all(
            color: getBoxColor(),
            width: 1.0,
          ),
        ),
        width: widget.keepDynamicWidth == true
            ? (MediaQuery.of(context).size.width * 1)
            : 120,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Stack(
              alignment: Alignment.topLeft,
              //crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Opacity(
                  opacity: widget.products?.active == true ? 1.0 : 0.3,
                  child: ClipRRect(
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10)),
                    child: CachedNetworkImage(
                      width: MediaQuery.of(context).size.width * .5,
                      imageUrl: widget.products?.image ?? "",
                      height: MediaQuery.sizeOf(context).height > 800
                          ? widget.keepDynamicWidth
                              ? MediaQuery.sizeOf(context).height * .08
                              : MediaQuery.sizeOf(context).height * .14
                          : MediaQuery.sizeOf(context).height * .095,
                      // height: MediaQuery.sizeOf(context).height * .1,
                      fit: BoxFit.fill,
                      // height: (MediaQuery
                      //     .of(context)
                      //     .size
                      //     .height * 0.12),
                      placeholder: (context, url) => const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.main,
                        ),
                      ),
                      errorWidget: (context, url, error) =>
                          Image.asset(
                            'assets/images/place_holder.png',
                            width: 30,
                            height: 30,
                            fit: BoxFit.fill,
                          ),
                    ),
                  ),
                ),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    ClipRRect(
                      borderRadius:
                          BorderRadius.only(topLeft: Radius.circular(10)),
                      child: Image.asset(
                        'assets/images/ic_discount_green_bg.png',
                        width: 30,
                        height: 30,
                        fit: BoxFit.fill,
                      ),
                    ),
                    Text(
                      widget.products!.price!.offer!.replaceAll("off", ""),
                      maxLines: 1,
                      softWrap: true,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          color: AppColors.white,
                          fontSize: Fontsize.normal1_1,
                          fontFamily: 'Ubuntu',
                          fontWeight: FontWeight.w700),
                    ),
                  ],
                ) //widget.item,
              ],
            ),
            Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Container(
                width: double.maxFinite,
                child: Text(
                  widget.products?.name ?? "-",
                  textAlign: TextAlign.start,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontSize: Fontsize.normal1,
                      fontFamily: 'Ubuntu',
                      fontWeight: FontWeight.w500),
                ),
              ),
            ),
            Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                  widget.products?.piece != null
                      ? "${widget.products?.piece} pieces $minMaxWeight"
                      : minMaxWeight,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontSize: Fontsize.normal1_1,
                      fontFamily: 'Ubuntu',
                      color: AppColors.sonic_silver,
                      fontWeight: FontWeight.w400)),
            ),
            Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Row(
                children: [
                  Text("${showPrice}",
                      style: const TextStyle(
                          fontSize: Fontsize.normal1,
                          fontFamily: 'Ubuntu',
                          color: AppColors.black,
                          fontWeight: FontWeight.w700)),
                  SizedBox(
                    width: 5,
                  ),
                  Text("${cutPrice}",
                      style: const TextStyle(
                          fontSize: Fontsize.normal2_1,
                          fontFamily: 'Ubuntu',
                          decorationColor: AppColors.sonic_silver,
                          decoration: TextDecoration.lineThrough,
                          color: AppColors.sonic_silver,
                          fontWeight: FontWeight.w400)),
                ],
              ),
            ),
            Spacer(),
            Align(
                alignment: Alignment.bottomRight,
                child: Padding(
                  padding: EdgeInsets.all(3),
                  child: checkboxOrController(widget.products),
                )),
/*            Container(
              width: (MediaQuery.of(context).size.width * 1),
              padding: EdgeInsets.all(3),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                ],
              ),
            )*/
          ],
        ),
        //),
      ),
      onTap: () {
        if (widget.products != null) {
          if (widget.products?.category?.toLowerCase().toString() ==
              Constants.daily) {
            setState(() {
              isChecked = !isChecked;
              checkUncheckAction(
                  isChecked, widget.enableDailyVegCheckbox, widget.products!);
            });
          }
        }
      },
    );
  }

  getOutOfStockColor(Products? products, bool? enable) {
    if (widget.products?.active == true) {
      if (widget.products?.category?.toLowerCase().toString() ==
          Constants.daily) {
        if (enable == true) {
          return AppColors.white;
        } else {
          return AppColors.greyLight2;
        }
      } else {
        return AppColors.white;
      }
    } else {
      return AppColors.greyLight2;
    }
  }

  checkboxOrController(Products? products) {
    if (products != null) {
      if (products.category?.toLowerCase().toString() == Constants.daily) {
        return checkbox(widget.enableDailyVegCheckbox, products);
      } else {
        if (products.customQuantity == 0) {
          return initialController(products);
        } else {
          return controller(products);
        }
      }
    }
  }

  checkbox(bool enable, Products? products) {
    //var multipleClicksProduct;
    if (products != null) {
      if (products.customQuantity == 1) {
        isChecked = true;
      } else {
        isChecked = false;
      }
      return Container(
        child: Theme(
          data: Theme.of(context).copyWith(
            unselectedWidgetColor:
                getOutOfStockColor(products, widget.enableDailyVegCheckbox),
          ),
          child: SizedBox(
              height: 24.0,
              width: 24.0,
              child: Checkbox(
                value: isChecked,
                onChanged: (newValue) {
                  checkUncheckAction(newValue!, enable, products);
                },
                shape: CircleBorder(),
                activeColor:
                    getOutOfStockColor(products, widget.enableDailyVegCheckbox),
              )),
        ),
      );
    }
  }

  checkUncheckAction(bool newValue, bool enable, Products products) {
    if (products.active == true) {
      checkboxControll(newValue!, enable, products);
    }
  }

  initialController(Products? products) {
    if (products != null) {
      return InkWell(
        child: Padding(
            padding: EdgeInsets.all(2),
            child: Container(
                width: double.infinity,
                height: 25,
                decoration: Common.getBoxDecoration(
                    products.active == false
                        ? AppColors.greyLight2
                        : AppColors.white,
                    4.0,
                    AppColors.platinum),
                child: products.active == false
                    ? outOfStock()
                    : const Center(
                        child: Padding(
                            padding: EdgeInsets.all(0),
                            child: Text(
                              "ADD",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: Fontsize.normal1_1,
                                  fontFamily: 'Ubuntu',
                                  color: AppColors.main,
                                  fontWeight: FontWeight.w500),
                            )),
                      ))),
        onTap: () {
          debugPrint(
              "produts-active${products.active} ${widget.membershipActive}");
          if (products.active == true) {
            if (widget.membershipActive == true) {
              setState(() {
                MixpanelController().add_item(
                    products.name.toString(),
                    products.category.toString(),
                    products.price?.totalPrice.toString() ?? "");
                widget.addToCart!(AddToCartRequest(
                    item: ItemRequest(productId: products.productId)));
                products.customQuantity += 1;
                checkboxOrController(products);
              });
            } else {
              navigateToMembership();
            }
          }
        },
      );
    }
  }

  controller(Products? products) {
    if (products != null) {
      return Padding(
        padding: EdgeInsets.all(0),
        child: Container(
          height: 25,
          width: double.infinity,
          decoration: Common.getBoxDecoration(
              getOutOfStockColor(products, widget.enableDailyVegCheckbox),
              4.0,
              AppColors.platinum),
          child: products.active == false
              ? outOfStock()
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(
                      width: 5,
                    ),
                    Expanded(
                        child: InkWell(
                      child: const Center(
                        child: Text("-",
                            style: TextStyle(
                                color: AppColors.main,
                                fontSize: Fontsize.normal1_1,
                                fontWeight: FontWeight.w700)),
                      ),
                      onTap: () {
                        if (products.active == true) {
                          if (widget.membershipActive == true) {
                            setState(() {
                              MixpanelController().remove_item(
                                  products.name.toString(),
                                  products.category.toString(),
                                  products.price?.totalPrice.toString() ?? "");
                              widget.removeFromCart!(AddToCartRequest(
                                  item: ItemRequest(
                                      productId: products.productId)));
                              if (products.customQuantity > 0) {
                                products.customQuantity -= 1;
                              } else {
                                products.customQuantity = 0;
                                checkboxOrController(products);
                              }
                            });
                          } else {
                            navigateToMembership();
                          }
                        }
                      },
                    )),
                    const SizedBox(
                      width: 7,
                    ),
                    Text(products.customQuantity.toString() ?? "0",
                        textAlign: TextAlign.start,
                        style: const TextStyle(
                            fontSize: Fontsize.normal1_1,
                            fontFamily: 'Ubuntu',
                            color: AppColors.main,
                            fontWeight: FontWeight.w700)),
                    const SizedBox(
                      width: 7,
                    ),
                    Expanded(
                        child: InkWell(
                      child: const Center(
                        child: Text("+",
                            style: TextStyle(
                                color: AppColors.main,
                                fontSize: Fontsize.normal1_1,
                                fontWeight: FontWeight.w700)),
                      ),
                      onTap: () {
                        if (widget.membershipActive == true) {
                          setState(() {
                            MixpanelController().add_item(
                                products.name.toString(),
                                products.category.toString(),
                                products.price?.totalPrice.toString() ?? "");
                            widget.addToCart!(AddToCartRequest(
                                item: ItemRequest(
                                    productId: products.productId)));
                            products.customQuantity += 1;
                          });
                        } else {
                          navigateToMembership();
                        }
                      },
                    )),
                    const SizedBox(
                      width: 5,
                    ),
                  ],
                ),
        ),
      );
    }
  }

  outOfStock() {
    return InkWell(
      child: const Center(
          child: Padding(
              padding: EdgeInsets.all(0),
              child: Text(
                Constants.outOfStock,
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: Fontsize.normal1_1,
                ),
              ))),
      onTap: () {},
    );
  }

  card(Products products) {
    if (products.active == true) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(
            width: 5,
          ),
          Expanded(
              child: InkWell(
            child: const Center(
              child: Text("-",
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: Fontsize.normal1_1,
                  )),
            ),
            onTap: () {
              if (widget.membershipActive == true) {
                setState(() {
                  MixpanelController().remove_item(
                      products.name.toString(),
                      products.category.toString(),
                      products.price?.totalPrice.toString() ?? "");
                  widget.removeFromCart!(AddToCartRequest(
                      item: ItemRequest(productId: products.productId)));
                  if (products.customQuantity > 0) {
                    products.customQuantity -= 1;
                  } else {
                    products.customQuantity = 0;
                    checkboxOrController(products);
                  }
                });
              } else {
                navigateToMembership();
              }
            },
          )),
          const SizedBox(
            width: 7,
          ),
          Text(products.customQuantity.toString() ?? "0",
              textAlign: TextAlign.start,
              style: const TextStyle(
                  fontSize: Fontsize.normal1_1,
                  fontFamily: 'Ubuntu',
                  color: AppColors.white,
                  fontWeight: FontWeight.w500)),
          const SizedBox(
            width: 7,
          ),
          Expanded(
              child: InkWell(
            child: const Center(
              child: Text("+",
                  style: TextStyle(
                      color: AppColors.white, fontSize: Fontsize.normal1_1)),
            ),
            onTap: () {
              if (widget.membershipActive == true) {
                setState(() {
                  MixpanelController().add_item(
                      products.name.toString(),
                      products.category.toString(),
                      products.price?.totalPrice.toString() ?? "");
                  widget.addToCart!(AddToCartRequest(
                      item: ItemRequest(productId: products.productId)));
                  products.customQuantity += 1;
                });
              } else {
                navigateToMembership();
              }
            },
          )),
          const SizedBox(
            width: 5,
          ),
        ],
      );
    } else {}
  }

  void navigateToMembership() {
    WidgetsBinding.instance.addPostFrameCallback(
        (_) => Navigator.of(context).pushNamed(Routes.membershipScreen));
  }

  void checkboxControll(bool newValue, bool enable, Products products) {
    if (widget.membershipActive == true) {
      if (enable) {
        setState(() {
          isChecked = newValue!;
          if (isChecked) {
            justAdded = products;
            widget.addToCart!(AddToCartRequest(
                item: ItemRequest(productId: products?.productId)));
            products.customQuantity += 1;
          } else {
            widget.removeFromCart!(AddToCartRequest(
                item: ItemRequest(productId: products.productId)));
            products.customQuantity -= 1;
          }
          if (widget.onChangedDailyVeg != null) {
            widget.onChangedDailyVeg!(DailyVegData(
                products: products,
                isChecked: isChecked,
                recentlyAdded: justAdded));
          }
        });
      } else {
        Common.showLongToastWithColor(
            "You have already ordered your daily vegetable for the day. Please choose vegetable from other categories ");
      }
    } else {
      navigateToMembership();
    }
  }
}

class DailyVegData {
  DailyVegData(
      {required this.products,
      required this.isChecked,
      required this.recentlyAdded});

  final Products? products;
  final bool isChecked;
  final Products? recentlyAdded;
}
