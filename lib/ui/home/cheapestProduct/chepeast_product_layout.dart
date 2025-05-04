import 'dart:math';
import 'package:bakulfresh/model/home/home_response.dart';
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:bakulfresh/utils/constants.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../utils/font_size.dart';

class CheapestProductLayout extends StatefulWidget {
  final String title;
  final List<CheapestProduct>? cheapestProduct;
  final VoidCallback onClick1;
  final VoidCallback onClick2;
  final bool isHorizontal;

  const CheapestProductLayout({
    super.key,
    this.cheapestProduct,
    required this.onClick1,
    required this.onClick2,
    required this.title,
    this.isHorizontal = true,
  });

  @override
  State<StatefulWidget> createState() => _CheapestProductLayout();
}

class _CheapestProductLayout extends State<CheapestProductLayout> {

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.title,
                style: const TextStyle(
                  fontSize: Fontsize.normal1,
                  fontFamily: 'Ubuntu',
                  fontWeight: FontWeight.w500,
                ),
              ),
              InkWell(
                onTap: () {
                  widget.onClick2();
                },
                child: const Text(
                  Constants.viewall,
                  style: TextStyle(
                    color: AppColors.main,
                    fontSize: Fontsize.normal2,
                    fontFamily: 'Ubuntu',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _buildProductGrid(),
        ],
      ),
    );
  }

  Widget _buildProductGrid() {
    final itemCount = min(
      widget.isHorizontal ? 3 : 6, // Minimum 3 for horizontal, 6 for vertical
      widget.cheapestProduct?.length ?? 0,
    );

    if (widget.isHorizontal) {
      return SizedBox(
        height: 220,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: itemCount,
          separatorBuilder: (context, index) => const SizedBox(width: 10),
          itemBuilder: (context, index) => SizedBox(
            width: MediaQuery.of(context).size.width * 0.30,
            child: buildProductCard(index),
          ),
        ),
      );
    } else {
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.7,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
        ),
        itemCount: itemCount,
        itemBuilder: (context, index) => buildProductCard(index),
      );
    }
  }
  // @override
  // Widget build(BuildContext context) {
  //   return Padding(
  //     padding: const EdgeInsets.all(10),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Text(
  //           widget.title,
  //           style: const TextStyle(
  //             fontSize: Fontsize.normal1,
  //             fontFamily: 'Ubuntu',
  //             fontWeight: FontWeight.w500,
  //           ),
  //         ),
  //         const SizedBox(height: 10),
  //         SizedBox(
  //           height: 220, // Adjusted to prevent overflow
  //           child: ListView.separated(
  //             scrollDirection: Axis.horizontal,
  //             itemCount: min(3, widget.cheapestProduct?.length ?? 0),
  //             separatorBuilder: (context, index) => const SizedBox(width: 10),
  //             itemBuilder: (context, index) => SizedBox(
  //               width: MediaQuery.of(context).size.width * 0.30,
  //               child: buildProductCard(index),
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  Widget buildProductCard(int index) {
    final product = widget.cheapestProduct?[index];
    if (product == null) return Container();

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            border: Border.all(
              color: AppColors.antiFlashWhite,
              width: 1.0,
            ),
            // borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min, // Crucial for preventing overflow
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image with discount badge
              SizedBox(
                height: 90, // Reduced image height
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(7), bottom: Radius.circular(7)),
                      child: CachedNetworkImage(
                        width: double.infinity,
                        height: 90,
                        imageUrl: product.image ?? "",
                        fit: BoxFit.cover,
                        placeholder: (context, url) => const Center(
                          child:
                              CircularProgressIndicator(color: AppColors.main),
                        ),
                        errorWidget: (context, url, error) => Image.asset(
                          'assets/images/place_holder.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        ClipRRect(
                          borderRadius:
                              const BorderRadius.only(topLeft: Radius.circular(10)),
                          child: Image.asset(
                            'assets/images/ic_discount_green_bg.png',
                            width: 30,
                            height: 30,
                            fit: BoxFit.fill,
                          ),
                        ),
                        Text(
                          product.offer.replaceAll("off", ""),
                          style: const TextStyle(
                            color: AppColors.white,
                            fontSize: Fontsize.normal2,
                            fontFamily: 'Ubuntu',
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),

              // Product details
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 6),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  // Crucial for preventing overflow
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Product name
                    Text(
                      product.name ?? "",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: Fontsize.normal1,
                        fontFamily: 'Ubuntu',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2), // Reduced spacing
                    // Weight
                    Text(
                      getWeightString(index: index),
                      style: const TextStyle(
                        color: AppColors.sonic_silver,
                        fontSize: Fontsize.normal2,
                        fontFamily: 'Ubuntu',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 2), // Reduced spacing
                    // Price
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "₹${product.price} ",
                            style: const TextStyle(
                              color: AppColors.black,
                              fontSize: Fontsize.normal1,
                              fontFamily: 'Ubuntu',
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          TextSpan(
                            text: "₹${product.marketPrice}",
                            style: const TextStyle(
                              decoration: TextDecoration.lineThrough,
                              color: AppColors.sonic_silver,
                              fontSize: Fontsize.normal2,
                              fontFamily: 'Ubuntu',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // const SizedBox(height: 6), // Reduced spacing
                  ],
                ),
              ),
              // ADD Button
            ],
          ),
        ),
        GestureDetector(
          onTap: () {
            print("add button clicked");
            widget.onClick2();
          },
          child: Container(
            alignment: Alignment.center,
            width: double.infinity,
            decoration: const BoxDecoration(
              border: Border(
                left: BorderSide(
                  color: AppColors.antiFlashWhite,
                  width: 1.0,
                ),
                bottom: BorderSide(
                  color: AppColors.antiFlashWhite,
                  width: 1.0,
                ),
                right: BorderSide(
                  color: AppColors.antiFlashWhite,
                  width: 1.0,
                ),
              ),
            ),
            padding: const EdgeInsets.all(10),
            child: Text(
              "ADD",
              style: TextStyle(
                color: product.active == true
                    ? AppColors.main
                    : AppColors.greyLight6,
                fontSize: Fontsize.normal2,
                fontFamily: 'Ubuntu',
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    );
  }

  String getWeightString({required int index}) {
    var product = widget.cheapestProduct?[index];
    if (product == null) return '';

    // Get the weight unit (e.g., "g", "kg")
    String weightUnit = product.maxWeightUnit ?? "";

    // Format the weight range (with unit)
    String weightRange = (product.minWeight == 0.0 || product.minWeight == null)
        ? "${product.maxWeight} $weightUnit"
        : "(${product.minWeight}$weightUnit - ${product.maxWeight}$weightUnit)";

    // If 'piece' is provided, include it in the output
    return product.piece != null
        ? "${product.piece} pieces $weightRange"
        : weightRange;
  }
}
