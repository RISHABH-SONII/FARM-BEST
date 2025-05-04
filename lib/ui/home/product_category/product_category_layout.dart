// import 'dart:math';
//
// import 'package:bakulfresh/model/home/home_response.dart';
// import 'package:bakulfresh/utils/app_colors.dart';
// import 'package:bakulfresh/utils/constants.dart';
// import 'package:bakulfresh/utils/font_size.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
//
// class ProductCategoryLayout extends StatelessWidget {
//   final String title;
//   final List<ProductCategories> categories;
//   final VoidCallback onViewAllTap;
//   final Function(int, ProductCategories) onCategoryTap;
//
//   const ProductCategoryLayout({
//     required this.title,
//     required this.categories,
//     required this.onViewAllTap,
//     required this.onCategoryTap,
//     super.key,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         const SizedBox(height: 10),
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 10),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 title,
//                 style: const TextStyle(
//                   fontSize: Fontsize.normal1,
//                   fontFamily: 'Ubuntu',
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//               InkWell(
//                 onTap: onViewAllTap,
//                 child: const Text(
//                   Constants.viewall,
//                   style: TextStyle(
//                     color: AppColors.main,
//                     fontSize: Fontsize.normal2,
//                     fontFamily: 'Ubuntu',
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(height: 10),
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 10),
//           child: GridView.builder(
//             shrinkWrap: true,
//             physics: const NeverScrollableScrollPhysics(),
//             gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: 2,
//               childAspectRatio: 0.5,
//               mainAxisSpacing: 10,
//               crossAxisSpacing: 10,
//               mainAxisExtent: 180,
//             ),
//             itemCount: min(6, categories.length - 1),
//             itemBuilder: (context, index) {
//               final item = categories[index + 1];
//               return Container(
//                 decoration: BoxDecoration(
//                   border: Border.all(color: AppColors.platinum, width: 1.0),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: InkWell(
//                   onTap: () => onCategoryTap(index, item),
//                   child: Padding(
//                     padding: const EdgeInsets.all(8),
//                     child: ClipRRect(
//                       borderRadius: BorderRadius.circular(6),
//                       child: CachedNetworkImage(
//                         imageUrl: item.image ?? "",
//                         fit: BoxFit.cover,
//                         width: double.infinity,
//                         placeholder: (context, url) => const Center(
//                           child: CircularProgressIndicator(
//                             color: AppColors.main,
//                           ),
//                         ),
//                         errorWidget: (context, url, error) => Image.asset(
//                           'assets/images/place_holder.png',
//                           fit: BoxFit.cover,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }

// import 'dart:math';
//
// import 'package:bakulfresh/model/home/home_response.dart';
// import 'package:bakulfresh/utils/app_colors.dart';
// import 'package:bakulfresh/utils/constants.dart';
// import 'package:bakulfresh/utils/font_size.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
//
// class ProductCategoryLayout extends StatelessWidget {
//   final String title;
//   final List<ProductCategories> categories;
//   final VoidCallback onViewAllTap;
//   final Function(int, ProductCategories) onCategoryTap;
//   final bool isHorizontal;
//
//   const ProductCategoryLayout({
//     super.key,
//     required this.title,
//     required this.categories,
//     required this.onViewAllTap,
//     required this.onCategoryTap,
//     this.isHorizontal = true,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final itemCount = min(isHorizontal ? 5 : 6, categories.length);
//
//     return Column(
//       children: [
//         const SizedBox(height: 10),
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 10),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 title,
//                 style: const TextStyle(
//                   fontSize: Fontsize.normal1,
//                   fontFamily: 'Ubuntu',
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//               InkWell(
//                 onTap: onViewAllTap,
//                 child: const Text(
//                   Constants.viewall,
//                   style: TextStyle(
//                     color: AppColors.main,
//                     fontSize: Fontsize.normal2,
//                     fontFamily: 'Ubuntu',
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(height: 10),
//         isHorizontal ? _buildHorizontalList(itemCount) : _buildGridView(itemCount),
//       ],
//     );
//   }
//
//   Widget _buildHorizontalList(int itemCount) {
//     return SizedBox(
//       height: 110,
//       child: ListView.separated(
//         padding: const EdgeInsets.symmetric(horizontal: 10),
//         scrollDirection: Axis.horizontal,
//         itemCount: itemCount,
//         separatorBuilder: (context, index) => const SizedBox(width: 10),
//         itemBuilder: (context, index) => _buildCategoryItem(index),
//       ),
//     );
//   }
//
//   Widget _buildGridView(int itemCount) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 10),
//       child: GridView.builder(
//         shrinkWrap: true,
//         physics: const NeverScrollableScrollPhysics(),
//         itemCount: itemCount,
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 3,
//           childAspectRatio: 0.9,
//           mainAxisSpacing: 10,
//           crossAxisSpacing: 10,
//         ),
//         itemBuilder: (context, index) => _buildCategoryItem(index),
//       ),
//     );
//   }
//
//   Widget _buildCategoryItem(int index) {
//     final category = categories[index];
//     return GestureDetector(
//       onTap: () => onCategoryTap(index, category),
//       child: Column(
//         children: [
//           Container(
//             width: 60,
//             height: 60,
//             decoration: const BoxDecoration(
//               shape: BoxShape.circle,
//               color: AppColors.grey,
//             ),
//             child: ClipOval(
//               child: CachedNetworkImage(
//                 imageUrl: category.image ?? "",
//                 fit: BoxFit.cover,
//                 placeholder: (context, url) => const Center(
//                   child: CircularProgressIndicator(strokeWidth: 2),
//                 ),
//                 errorWidget: (context, url, error) => const Icon(Icons.error),
//               ),
//             ),
//           ),
//           // const SizedBox(height: 5),
//           // Text(
//           //   category. ?? "",
//           //   maxLines: 1,
//           //   overflow: TextOverflow.ellipsis,
//           //   style: const TextStyle(
//           //     fontSize: Fontsize.normal2,
//           //     fontWeight: FontWeight.w500,
//           //     fontFamily: 'Ubuntu',
//           //   ),
//           // ),
//         ],
//       ),
//     );
//   }
// }
//

import 'dart:math';
import 'package:bakulfresh/model/home/home_response.dart';
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:bakulfresh/utils/constants.dart';
import 'package:bakulfresh/utils/font_size.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class ProductCategoryLayout extends StatelessWidget {
  final String title;
  final List<ProductCategories> categories;
  final VoidCallback onViewAllTap;
  final Function(int, ProductCategories) onCategoryTap;
  final bool isHorizontal;

  const ProductCategoryLayout({
    required this.title,
    required this.categories,
    required this.onViewAllTap,
    required this.onCategoryTap,
    this.isHorizontal = true,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final itemCount = min(isHorizontal ? 3 : 6, categories.length);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: Fontsize.normal1,
                  fontFamily: 'Ubuntu',
                  fontWeight: FontWeight.w500,
                ),
              ),
              InkWell(
                onTap: onViewAllTap,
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
          // const SizedBox(height: 10),
          isHorizontal
              ? SizedBox(
                  height: 140,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: itemCount,
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 10),
                    itemBuilder: (context, index) => SizedBox(
                      width: MediaQuery.of(context).size.width * 0.30,
                      child: _buildCategoryItem(context, index),
                    ),
                  ),
                )
              : GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: itemCount,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 1,
                    crossAxisSpacing: 0.5,
                    mainAxisSpacing: 0.5,
                  ),
                  itemBuilder: (context, index) =>
                      _buildCategoryItem(context, index),
                ),
        ],
      ),
    );
  }

  Widget _buildCategoryItem(BuildContext context, int index) {
    final category = categories[index];
    return GestureDetector(
      onTap: () => onCategoryTap(index, category),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: CachedNetworkImage(
                imageUrl: category.image ?? '',
                height: 100,
                width: 150,
                fit: BoxFit.contain,
                placeholder: (context, url) => const Center(
                  child: CircularProgressIndicator(color: AppColors.main),
                ),
                errorWidget: (context, url, error) => Image.asset(
                  'assets/images/place_holder.png',
                  height: 120,
                  width: 120,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          // const SizedBox(height: 6),
          // Text(
          //   category.name ?? '',
          //   maxLines: 1,
          //   overflow: TextOverflow.ellipsis,
          //   style: const TextStyle(
          //     fontSize: Fontsize.normal2,
          //     fontFamily: 'Ubuntu',
          //     fontWeight: FontWeight.w500,
          //   ),
          //   textAlign: TextAlign.center,
          // ),
        ],
      ),
    );
  }
}
