import 'package:bakulfresh/ui/category/category_card.dart';
import 'package:bakulfresh/ui/category/category_cubit.dart';
import 'package:bakulfresh/ui/category/category_state.dart';
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vertical_tabs_flutter/vertical_tabs.dart';

import '../../di/di_module.dart';
import '../../model/categoriesAndProducts/categories_and_products_response.dart';
import '../../utils/routes.dart';

class CategoryContentScreen extends StatefulWidget {
  //final HomeResponse homeResponse;
  final List<Products>? products;
  final String? type;
  final VoidCallback callback;

  const CategoryContentScreen({super.key, this.products, required this.type, required this.callback, });

  @override
  State<StatefulWidget> createState() => _CategoryContentScreen();
}

class _CategoryContentScreen extends State<CategoryContentScreen> {

  final List<String> items = [
    'assets/images/ic_item.png',
    'assets/images/ic_item.png',
    'assets/images/ic_item.png',
  ];
  bool isChecked = false;

  late CategoryCubit bloc;
  List<String>? categories;
  SuccessCategory? successCategory;

  @override
  void initState() {
    super.initState();

    //categories = widget.homeResponse.data?.productCategories;
    //String? firstType = categories?.first;

    //bloc = getIt<CategoryCubit>();
    if (widget.type != null) {
      //bloc.getProducts(widget.type!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container();

    /*return SafeArea(
        child: BlocProvider<CategoryCubit>(
            create: (context) => getIt<CategoryCubit>(),
            child: Scaffold(
              body: BlocBuilder<CategoryCubit, CategoryState>(
                  builder: (context, state) {
                if (state is SuccessCategory) {
                  //successCategory = state;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GridView.builder(
                        shrinkWrap: true,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                        ),
                        itemCount: widget.products?.length,
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              Navigator.of(context).pushNamed(Routes.categoryScreen);
                            },
                            child: Container(
                                child: CategoryCard(
                                  item: items[index],
                                  onChanged: (value) {
                                    widget.callback;
                                  },
                                  products: widget.products![index],
                                  enableCheckbox: false,
                                )),
                          );
                        },
                      ),
                    ],
                  );
                }
                return Container(child: Text("not found"),);
              }),
            )));*/
  }


}
