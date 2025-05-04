import 'package:bakulfresh/ui/category/product_search_card.dart';
import 'package:bakulfresh/utils/common.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../di/di_module.dart';
import '../../../model/categoriesAndProducts/categories_and_products_response.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/constants.dart';
import '../../../utils/font_size.dart';
import '../../../utils/shared_pref.dart';
import '../category_card.dart';
import '../category_cubit.dart';
import '../category_state.dart';

class CategorySearchScreen extends StatefulWidget {
  final bool membershipActive;
  final bool allowedDailyOrder;
  CategorySearchScreen(
      {required this.membershipActive, required this.allowedDailyOrder});

  @override
  State<StatefulWidget> createState() => _CategorySearchScreen();
}

class _CategorySearchScreen extends State<CategorySearchScreen>
    with WidgetsBindingObserver {
  List<String> categoriesSearch = [];
  List<String> reversed = [];
  String? maintitle = null;
  bool isDailyVegSelected = false;
  Products? selectedDailyVeg;
  bool isOtherVegSelected = false;
  bool somethingChanged = false;
  bool isKeyboardOpen = false;
  final TextEditingController _textEditingController = TextEditingController();
  var bloc = getIt<CategoryCubit>();
  SuccessCartSearchCategory? successCategory;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    loadLastSearch();
  }

  loadLastSearch() async {
    var list = await getIt<SharedPref>().getCategoriesSearch();
    setState(() {
      categoriesSearch = list ?? [];
      reversed = categoriesSearch.reversed.toList();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _textEditingController.dispose();
    super.dispose();
  }

  void onTextChanged(String text) {
    if (text.length > 2) {
      bloc.searchCategories(text);
      setState(() {
        if ((categoriesSearch.length ?? 0) > 1) {
          categoriesSearch.removeAt(0);
        }
        categoriesSearch.add(text);
        getIt<SharedPref>().saveCategoriesSearch(categoriesSearch);
        reversed = categoriesSearch.reversed.toList();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        child: BlocProvider<CategoryCubit>.value(
            value: getIt<CategoryCubit>(),
            child: Scaffold(
              resizeToAvoidBottomInset: false,
              backgroundColor: Colors.white,
              body: BlocBuilder<CategoryCubit, CategoryState>(
                  builder: (context, state) {
                if (state is SuccessCartSearchCategory) {
                  successCategory = state;
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 50),
                    Padding(
                        padding: EdgeInsets.only(top: 10),
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconButton(
                                icon: Icon(Icons.arrow_back),
                                onPressed: () {
                                  Common.closeKeyboard();
                                  Navigator.pop(context, true);
                                },
                              ),
                              Expanded(
                                  child: Padding(
                                padding: const EdgeInsets.only(right: 16),
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10.0),
                                    border: Border.all(
                                        color: AppColors.main, width: 1.0),
                                  ),
                                  child: Row(
                                    children: [
                                      const Padding(
                                        padding: EdgeInsets.all(8.0),
                                        child: Icon(Icons.search,
                                            color: AppColors.grey),
                                      ),
                                      Expanded(
                                        child: TextField(
                                          controller: _textEditingController,
                                          onChanged: onTextChanged,
                                          decoration: const InputDecoration(
                                            hintText: 'Search...',
                                            border: InputBorder.none,
                                          ),
                                        ),
                                      ),
                                      IconButton(
                                        icon: Icon(Icons.clear,
                                            color: AppColors.grey),
                                        onPressed: () {
                                          _textEditingController.clear();
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              )),
                            ])),
                    Container(
                      color: AppColors.greyLight,
                      height: 10,
                    ),
                    Visibility(
                        visible: (reversed.length ?? 0) > 0 ? true : false,
                        child: Padding(
                          padding: EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(Constants.lastSearch ?? "-",
                                  style: TextStyle(
                                      fontSize: Fontsize.normal1,
                                      fontFamily: 'Ubuntu',
                                      fontWeight: FontWeight.normal)),
                              lastSearch()
                            ],
                          ),
                        )),
                    Container(
                      color: AppColors.greyLight,
                      height: 10,
                    ),
                    Padding(
                      padding: EdgeInsets.all(10),
                      child: provideContentOfTab(),
                    ),
                  ],
                );
              }),
            )),
        onWillPop: () async {
          Navigator.pop(context, true);
          return false;
        });
  }

  GridView provideContentOfTab() {
    var membershipActive = widget.membershipActive;
    List<CategoryProductData>? data =
        successCategory?.categoriesAndProducts.data;
    var enableDailyVeg = membershipActive && widget.allowedDailyOrder;
    List<CategoryProductData>? allData = [];
    List<Products?>? allProducts = [];

    if (data != null) {
      for (var i = 0; i < data.length; i++) {
        allData.add(data[i]);
        for (var j = 0; j < (data[i].products?.length ?? 0); j++) {
          allProducts.add(data[i].products?[j]);
        }
      }
    }
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      scrollDirection: Axis.vertical,
      padding: EdgeInsets.zero,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisExtent: MediaQuery.sizeOf(context).height < 600
              ? MediaQuery.sizeOf(context).height * .35
              : MediaQuery.sizeOf(context).height * .27
          //childAspectRatio:(MediaQuery.of(context).size.height * 0.00060)
          ),
      itemCount: allProducts.length,
      itemBuilder: (context, index) {
        return ProductSearchCard(
          membershipActive: true, //membershipActive,//TODO SENDING DEFAULT TRUE
          onChangedDailyVeg: (value) {
            setState(() {
              isDailyVegSelected = value.isChecked;
              if (selectedDailyVeg != null && data != null) {
                //removing previously selected daliy veg
                for (var d in data) {
                  if (d.category?.title?.toLowerCase() == Constants.daily &&
                      d.products != null) {
                    for (var i in d.products!) {
                      if ((i.productId == selectedDailyVeg?.productId) &&
                          (i.productId != value.recentlyAdded?.productId)) {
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
          products: allProducts[index],
          enableDailyVegCheckbox: enableDailyVeg, //checkEnable(),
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
    );
  }

  lastSearch() {
    return Container(
        height: 50,
        child: ListView.builder(
          shrinkWrap: true,
          scrollDirection: Axis.horizontal,
          itemCount: reversed.length,
          itemBuilder: (context, index) {
            return InkWell(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.0),
                  color: AppColors.main.withOpacity(.6),
                ),
                padding:
                    EdgeInsets.only(top: 10, bottom: 10, left: 20, right: 20),
                margin: EdgeInsets.only(right: 10, top: 10),
                child: Text(reversed[index] ?? "",
                    style: const TextStyle(
                        fontSize: Fontsize.normal1,
                        color: AppColors.white,
                        fontFamily: 'Ubuntu',
                        fontWeight: FontWeight.w400)),
              ),
              onTap: () {
                _textEditingController.text = reversed[index];
                onTextChanged(_textEditingController.text);
              },
            );
          },
        ));
  }

  @override
  void didChangeMetrics() {
    setState(() {
      isKeyboardOpen = WidgetsBinding.instance?.window.viewInsets.bottom != 0;
    });
  }
}
