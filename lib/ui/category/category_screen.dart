import 'package:bakulfresh/main.dart';
import 'package:bakulfresh/model/categoriesAndProducts/categories_and_products_response.dart';
import 'package:bakulfresh/ui/category/category_card.dart';
import 'package:bakulfresh/ui/category/category_cubit.dart';
import 'package:bakulfresh/ui/category/category_state.dart';
import 'package:bakulfresh/ui/category/category_view.dart';
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:bakulfresh/utils/common.dart';
import 'package:bakulfresh/utils/generic_button.dart';
import 'package:bakulfresh/utils/generic_button_white.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:vertical_tabs_flutter/vertical_tabs.dart';

import '../../di/di_module.dart';
import '../../model/home/home_response.dart' as home;
import '../../model/supplyChain/add_to_cart_request.dart';
import '../../model/supplyChain/cart_list_response.dart';
import '../../repository/IProductsRepository.dart';
import '../../utils/constants.dart';
import '../../utils/font_size.dart';
import '../../utils/generic_button_go_to_cart.dart';
import '../../utils/mixpanel_controller.dart';
import '../../utils/nav_key.dart';
import '../../utils/routes.dart';
import '../home/home_state.dart';

class CategoryScreen extends StatefulWidget {
  final home.HomeResponse? homeResponse;
  final int? selectedTabIndex;
  String? selectedTitle;
  final bool allowedDailyOrder;

  CategoryScreen(
    this.selectedTitle, {
    super.key,
    this.selectedTabIndex,
    this.homeResponse,
    required this.allowedDailyOrder,
  });

  @override
  State<StatefulWidget> createState() => _CategoryScreen();
}

class _CategoryScreen extends State<CategoryScreen>
    with TickerProviderStateMixin {
  bool showCheapestProduct = false;
  bool isDailyVegSelected = false;
  Products? selectedDailyVeg;
  bool isOtherVegSelected = false;
  SuccessCategory? successCategory;
  SuccessCartListFCategory? successCartList;
  String? maintitle;
  int totalItemCount = 0;
  int selectedTabIndex = 0;
  bool once = true;
  int? openThisIndex;
  var bloc;
  Container? genericButtonContainer;
  bool enableDailyVeg = true;
  bool somethingChanged = false;
  List<Products>? cheapestProduct;

  @override
  void initState() {
    super.initState();
    debugPrint(
        "CATEGORY-SCREEN ${widget.selectedTitle} ${widget.selectedTabIndex}");
    successCartList = null;
    successCategory = null;
    bloc = getIt<CategoryCubit>();
    bloc.getCartList();
    changecolor = widget.selectedTabIndex;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.ghostWhite,
      child: SafeArea(
        child: BlocProvider<CategoryCubit>.value(
            value: getIt<CategoryCubit>(),
            child: Scaffold(
              backgroundColor: AppColors.ghostWhite,
              appBar: Common.getCommonAppBar(),
              body: BlocBuilder<CategoryCubit, CategoryState?>(
                  builder: (context, state) {
                if (state is RefreshCategory) {
                } else if (state is SuccessCartListFCategory) {
                  successCartList = state;
                  once = true;
                  bloc.getCategoriesAndProducts();
                  setTextForGenericButton(
                      successCartList?.cartListResponse.data);
                } else if (state is SuccessCategory) {
                  showCheapestProduct = false;
                  successCategory = state;
                  if (once) {
                    changecolor = widget.selectedTabIndex;
                    once = false;
                    mapping();
                  }
                  return mainContainer();
                } else if (state is SuccessAddFCategory) {
                  somethingChanged = true;
                  setTextForGenericButton(state.addToCartResponse.data);
                  if (successCategory != null) {
                    return mainContainer();
                  }
                } else if (state is SuccessRemoveFCategory) {
                  somethingChanged = true;
                  setTextForGenericButton(state.removeFromCartResponse.data);
                  if (successCategory != null) {
                    return mainContainer();
                  }
                } else if (state is SuccessCheckoutProducts) {
                  if (state.checkoutProductResponse.data.products.isNotEmpty) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      setState(() {
                        showCheapestProduct = true;
                        cheapestProduct =
                            state.checkoutProductResponse.data.products;
                      });
                    });
                    if (successCategory != null) {
                      return mainContainer();
                    }
                  } else {
                    showCheapestProduct = false;
                    checkout("gotocart");
                  }
                }
                return Container(
                  child: Text("default"),
                );
              }),
            )),
      ),
    );
  }

  mainContainer() {
    return Container(
      color: AppColors.ghostWhite,
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20),
                  Padding(
                      padding: EdgeInsets.all(0),
                      child: Row(children: [
                        IconButton(
                          icon: Icon(Icons.arrow_back),
                          onPressed: () {
                            Navigator.pop(context, somethingChanged);
                          },
                        ),
                        Expanded(
                            child: Text(maintitle ?? "-",
                                textAlign: TextAlign.left,
                                style: const TextStyle(
                                    fontSize: Fontsize.heading1,
                                    fontFamily: 'Ubuntu',
                                    fontWeight: FontWeight.bold))),
                        InkWell(
                          child: Container(
                            margin: EdgeInsets.only(right: 10),
                            child: SvgPicture.asset(
                              'assets/images/ic_search.svg',
                              color: AppColors.main,
                            ),
                          ),
                          onTap: () async {
                            var somethingChanged = await Navigator.of(context)
                                .pushNamed(Routes.categorySearch,
                                    arguments: CategorySearchArguments(
                                        membershipActive: widget.homeResponse
                                                ?.data?.membership?.status ==
                                            Constants.active,
                                        allowedDailyOrder:
                                            widget.allowedDailyOrder));
                            if (somethingChanged != null &&
                                somethingChanged == true) {
                              bloc.getCartList();
                            }
                          },
                        )
                      ])),
                  SizedBox(height: 16.0),
                  Expanded(child: tabs()),
                  SizedBox(height: 0),
                ],
              )),
              Visibility(
                visible: showOrHideCheckout(),
                child: Container(
                    color: AppColors.greyLight,
                    child: Column(
                      children: [
                        info(),
                        // GenericButtonGoToCart(
                        //   leftString: null,
                        //   leftContainer: genericButtonContainer,
                        //   right: Constants.goToCart,
                        //   onPressed: () async {
                        //     bloc.getCheckoutProducts();
                        //   },
                        //   width: double.infinity,
                        // ),
                      ],
                    )),
              ),
              successCartList == null
                  ? SizedBox.shrink()
                  : successCartList!.cartListResponse.data?.totalItems == 0
                      ? SizedBox.shrink()
                      : Container(
                          padding: EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                              color: AppColors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.greyLight1,
                                  blurRadius: 50,
                                  offset: Offset(1, 8), // Shadow position
                                ),
                              ],
                              borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(12),
                                  topRight: Radius.circular(12))),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 15),
                                child: Text(
                                    "${successCartList!.cartListResponse.data!.delivery_message}",
                                    style: const TextStyle(
                                        fontSize: Fontsize.normal1,
                                        fontFamily: 'Ubuntu',
                                        fontWeight: FontWeight.normal)),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 8),
                                child: Divider(height: .5),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                child: Row(
                                  children: [
                                    Image.asset(
                                      'assets/images/farmsbest.png',
                                      width: 50,
                                    ),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    Text(
                                      "${successCartList!.cartListResponse.data?.totalItems.toString()} Items ",
                                      style: TextStyle(
                                        color: AppColors.black,
                                        fontSize: Fontsize.normal,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'Ubuntu',
                                      ),
                                    ),
                                    Container(
                                      width: 2,
                                      color: AppColors.black,
                                      height: 20,
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                        "₹ ${successCartList!.cartListResponse?.data?.totalPrice.toString()} ",
                                        style: TextStyle(
                                          color: AppColors.black,
                                          fontSize: Fontsize.normal,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: 'Ubuntu',
                                        )),
                                    Text(
                                      "₹ ${successCartList!.cartListResponse?.data?.totalMarketPrice.toString()} ",
                                      style: TextStyle(
                                        color: AppColors.black,
                                        decoration: TextDecoration.lineThrough,
                                        decorationColor: AppColors.black,
                                        fontFamily: 'Ubuntu',
                                      ),
                                    ),
                                    Spacer(),
                                    Container(
                                      decoration: Common.getBoxDecoration(
                                          AppColors.main.withOpacity(.6),
                                          20.0,
                                          AppColors.main.withOpacity(.6)),
                                      child: Padding(
                                        padding: EdgeInsets.all(5.0),
                                        child: InkWell(
                                          onTap: () {
                                            bloc.getCheckoutProducts();
                                          },
                                          child: Text(Constants.goToCart,
                                              textAlign: TextAlign.left,
                                              style: const TextStyle(
                                                  color: AppColors.white,
                                                  fontSize: Fontsize.normal1,
                                                  fontFamily: 'Ubuntu',
                                                  fontWeight:
                                                      FontWeight.normal)),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
            ],
          ),
          Visibility(
            visible: showCheapestProduct,
            child: newCheapestProduct(),
          )
        ],
      ),
    );
  }

  setTextForGenericButton(CartData? data) {
    successCartList?.cartListResponse.data = data;
    totalItemCount = data?.totalItems ?? 0;
    genericButtonContainer = Common.textForButton(data?.totalItems.toString(),
        data?.totalMarketPrice.toString(), data?.totalPrice.toString(), false);
  }

  showOrHideCheckout() {
    if (totalItemCount > 0) {
      return true;
    } else {
      return false;
    }
  }

  Widget tabs() {
    int? openThisIndex;
    List<CategoryProductData>? data =
        successCategory!.categoriesAndProducts.data;
    if (data != null) {
      for (int i = 0; i < data.length; i++) {
        if (widget.selectedTitle != null) {
          if (data[i].category?.title?.toLowerCase() ==
              widget.selectedTitle?.toLowerCase()) {
            openThisIndex = i;
          }
        }
      }
      for(int indexVal=0;indexVal<successCategory!.categoriesAndProducts.data!.length;indexVal++){
        var item=successCategory!.categoriesAndProducts.data![indexVal];
        if(item.category!.title==widget.selectedTitle){
          selectedTabIndex=indexVal;
          break;
        }
      }
    }

    return Container(
      color: AppColors.ghostWhite,
      child: CategoryView(
        tabsWidth: (MediaQuery.of(context).size.width * 0.21),
        // indicatorSide: IndicatorSide.start,
        indicatorWidth: 8,
        selectedTabBackgroundColor: AppColors.transparent,
        indicatorColor: AppColors.green,
        tabBackgroundColor: AppColors.white,
        backgroundColor: AppColors.white,
        tabs: provideCategoryTab(),
        contents: provideContentOfTab(),
        initialIndex: selectedTabIndex,

        //customSelectIndex: openThisIndex,
        // onTabChange: (index){
        //   setState(() {
        //     changecolor = index;
        //   });
        // },
      ),
    );
  }

  var changecolor = null;

  List<Tab> provideCategoryTab() {
    List<Tab> tab = [];
    List<CategoryProductData>? data =
        successCategory!.categoriesAndProducts.data;
    if (data != null) {
      for (int i = 0; i < data.length; i++) {
        tab.add(Tab(
            child: Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
          padding: const EdgeInsets.only(left: 5),
          child: CachedNetworkImage(
            height: MediaQuery.sizeOf(context).width * .245,
            width: MediaQuery.sizeOf(context).width * .245,
            imageUrl: data[i].category?.image ?? "",
            placeholder: (context, url) => const Center(
              child: CircularProgressIndicator(
                color: AppColors.main,
              ),
            ),
            errorWidget: (context, url, error) =>  Image.asset(
              'assets/images/place_holder.png',
              width: 30,
              height: 30,
              fit: BoxFit.fill,
            ),
          ),
        )));
      }
    }
    return tab;
  }

  List<Container> provideContentOfTab() {
    var membershipActive =
        widget.homeResponse?.data?.membership?.status == Constants.active;
    List<Container> container = [];
    List<CategoryProductData>? data =
        successCategory?.categoriesAndProducts.data;
    enableDailyVeg = membershipActive && widget.allowedDailyOrder;

    if (data != null) {
      for (var i = 0; i < data.length; i++) {
        container.add(Container(
          decoration: BoxDecoration(
              color: AppColors.white, borderRadius: BorderRadius.circular(10)),
          child: Container(
              decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(10)),
              padding: EdgeInsets.all(10),
              child: GridView.builder(
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisExtent: MediaQuery.sizeOf(context).height < 600
                        ? MediaQuery.sizeOf(context).height * .35
                        : MediaQuery.sizeOf(context).height * .29
                    //childAspectRatio:(MediaQuery.of(context).size.height * 0.00060)
                    ),
                itemCount: data[i].count,
                itemBuilder: (context, index) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    setState(() {
                      maintitle =
                          "${data[i].category?.title} (${data[i].count})";
                    });
                  });
                  return ProductCard(
                    membershipActive:
                        true, //membershipActive, //TODO SENDING DEFAULT TRUE
                    onChangedDailyVeg: (value) {
                      setState(() {
                        isDailyVegSelected = value.isChecked;
                        if (selectedDailyVeg != null) {
                          //removing previously selected daliy veg
                          for (var d in data) {
                            if (d.category?.title?.toLowerCase() ==
                                    Constants.daily &&
                                d.products != null) {
                              for (var i in d.products!) {
                                if ((i.productId ==
                                        selectedDailyVeg?.productId) &&
                                    (i.productId !=
                                        value.recentlyAdded?.productId)) {
                                  /*bloc.removeFromCart!(AddToCartRequest(
                                        item: ItemRequest(
                                            productId: i.productId)));*/
                                  i.customQuantity = 0;
                                  break;
                                }
                              }
                            }
                          }
                        }
                        selectedDailyVeg = value.products;
                      });
                    },
                    products: data[i].products?[index],
                    enableDailyVegCheckbox: enableDailyVeg,
                    //checkEnable(),
                    addToCart: (addToCart) {
                      bloc.addToCart(addToCart);
                      setState(() {
                        //totalItemCount += 1;
                      });
                    },
                    removeFromCart: (addToCart) {
                      bloc.removeFromCart(addToCart);
                      setState(() {
                        //totalItemCount -= 1;
                      });
                    },
                    keepDynamicWidth: false,
                  );
                },
              )),
        ));
      }
    }
    return container;
  }

  LimitReached(CategoryProductData categoryProductData, bool membershipActive) {
    if (categoryProductData.category?.title?.toLowerCase() == Constants.daily) {
      var visblity = membershipActive && !widget.allowedDailyOrder;
      return Visibility(
          visible: visblity,
          child: Container(
              padding: EdgeInsets.all(7),
              color: AppColors.greyLight,
              child: Row(
                children: [
                  Image.asset('assets/images/ic_info_red.png'),
                  const SizedBox(width: 5),
                  const Flexible(
                    child: Text(Constants.youHaveAlready,
                        textAlign: TextAlign.start,
                        style: TextStyle(
                            fontSize: Fontsize.normal1,
                            fontFamily: 'Ubuntu',
                            fontWeight: FontWeight.bold)),
                  )
                ],
              )));
    } else {
      return Container();
    }
  }

  limitReachedLayoutx() {
    return Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        padding: EdgeInsets.all(20),
        child: Row(
          children: [
            Image.asset('assets/images/ic_info_red.png'),
            const SizedBox(width: 5),
            const Flexible(
              child: Text(Constants.youHaveAlready,
                  textAlign: TextAlign.start,
                  style: TextStyle(
                      fontSize: Fontsize.normal1,
                      fontFamily: 'Ubuntu',
                      fontWeight: FontWeight.bold)),
            )
          ],
        ));
  }

  checkEnable() {
    if (isDailyVegSelected) {
      return false;
    } else {
      return true;
    }
  }

  void mapping() {
    var count = successCartList?.cartListResponse.data?.items?.length;
    if (count != null && count > 0) {
      List<CategoryProductData>? data =
          successCategory?.categoriesAndProducts.data!;
      List<Products>? cartData = successCartList?.cartListResponse.data?.items!;
      if (data == null) {
        return;
      }
      if (cartData == null) {
        return;
      }

      for (var i in data) {
        for (var j in cartData) {
          //if(i.category.title.toLowerCase() == j.)
          if (i.products != null) {
            for (var p in i.products!) {
              if (p.productId == j.productId) {
                if (p.category?.toLowerCase().toString() == Constants.daily) {
                  selectedDailyVeg = p;
                  isDailyVegSelected = true;
                }
                p.customQuantity = j.count?.toInt() ?? 0;
                //totalItemCount += 1;
                print("ger: ${p.customQuantity}");
              }
            }
          }
        }
      }
    }
  }

  info() {
    String? image;
    String? text = "";
    String? action = "";
    bool showInfo = false;
    if (enableDailyVeg) {
      showInfo = true;
      if (isDailyVegSelected) {
        image = selectedDailyVeg?.image;
        text =
            "You have selected ${selectedDailyVeg?.name} as your daily vegetable";
        action = "Change";
      } else {
        image;
        text = Constants.youHaveForgetToAdd;
        action = "Add";
      }
    } else {
      showInfo = false;
    }

    return Visibility(
        visible: showInfo,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: AppColors.white,
            border: Border.all(
              color: AppColors.greyLight,
              width: 1.0,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(5),
            child: Column(
              children: [
                Row(
                  children: [
                    Visibility(
                      visible: isDailyVegSelected,
                      child: Image.network(image ?? "", width: 30, height: 30),
                    ),
                    const SizedBox(height: 30),
                    Expanded(
                        child: Padding(
                            padding: EdgeInsets.all(5),
                            child: Text(text,
                                style: const TextStyle(
                                    fontSize: Fontsize.normal1,
                                    fontFamily: 'Ubuntu',
                                    color: AppColors.grey,
                                    fontWeight: FontWeight.normal)))),
                    const SizedBox(height: 30),
                    InkWell(
                      child: Text(action,
                          style: const TextStyle(
                              fontSize: Fontsize.normal1,
                              fontFamily: 'Ubuntu',
                              color: AppColors.main,
                              fontWeight: FontWeight.bold)),
                      onTap: () {
                        widget.selectedTitle = Constants.daily;
                        if (successCategory != null) {
                          bloc.emitRefresh();
                          Future.delayed(const Duration(milliseconds: 500), () {
                            bloc.emitSuccess(
                                successCategory!.categoriesAndProducts);
                          });
                        }
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ));
  }

  refresh() {
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (BuildContext context) => widget));
  }

  newCheapestProduct() {
    return Container(
      color: Colors.black.withOpacity(0.7),
      child: Center(
        child: Container(
            margin: EdgeInsets.all(20),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Wrap(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(Constants.productsYouMayAlsoLikeToOrder,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: Fontsize.normal1,
                            fontFamily: 'Ubuntu',
                            fontWeight: FontWeight.bold)),
                    SingleChildScrollView(
                      child: Container(
                        height: 400,
                        child: newCheapestProductList(),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                            child: GenericButtonWhite(
                          text: Constants.skip,
                          onPressed: () {
                            checkout("skip_cheapest_product");
                          },
                          width: null,
                        )),
                        SizedBox(
                          width: 20,
                        ),
                        Expanded(
                            child: GenericButton(
                          text: Constants.goToCart,
                          onPressed: () {
                            checkout("gotocart_cheapest_product");
                          },
                          width: null,
                          enable: true,
                        )),
                      ],
                    )
                  ],
                )
              ],
            )),
      ),
    );
  }

  newCheapestProductList() {
    var membershipActive =
        widget.homeResponse?.data?.membership?.status == Constants.active;

    return GridView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: (MediaQuery.of(context).size.height * 0.00085)),
      itemCount: cheapestProduct?.length,
      itemBuilder: (context, index) {
        return ProductCard(
          membershipActive: true, //membershipActive,//TODO SENDING DEFAULT TRUE
          onChangedDailyVeg: (value) {},
          products: cheapestProduct?[index],
          enableDailyVegCheckbox: enableDailyVeg,
          //checkEnable(),
          addToCart: (addToCart) {
            bloc.addToCart(addToCart);
            setState(() {
              //totalItemCount += 1;
            });
          },
          removeFromCart: (addToCart) {
            bloc.removeFromCart(addToCart);
            setState(() {
              //totalItemCount -= 1;
            });
          },
          keepDynamicWidth: true,
        );
      },
    );
  }

  checkout(String checkoutFrom) async {
    MixpanelController().go_to_cart(
        successCartList?.cartListResponse.data?.totalPrice.toString() ?? "",
        successCartList?.cartListResponse.data?.totalItems.toString() ?? "",
        checkoutFrom);
    final somethingChanged =
        await Navigator.of(context).pushNamed(Routes.cartScreen);
    if (somethingChanged != null) {
      if (somethingChanged == true) {
        print("we herexd");
        bloc.getCartList();
        //refresh();
      }
    }
  }
}

class CategorySearchArguments {
  final bool membershipActive;
  final bool allowedDailyOrder;

  CategorySearchArguments(
      {required this.membershipActive, required this.allowedDailyOrder});
}

class CategoryArguments {
  final SuccessHome successHome;
  final int? selectedTabIndex;
  final String? selectedTitle;
  final bool? allowedDailyOrder;

  CategoryArguments(
      this.selectedTabIndex, this.selectedTitle, this.allowedDailyOrder,
      {required this.successHome});
}
