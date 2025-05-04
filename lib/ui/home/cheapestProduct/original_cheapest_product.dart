// import 'dart:ui';
//
// import 'package:bakulfresh/model/home/home_response.dart';
// import 'package:bakulfresh/utils/app_colors.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// import '../../../utils/common.dart';
// import '../../../utils/constants.dart';
// import '../../../utils/font_size.dart';
//
// class CheapestProductLayout extends StatefulWidget {
//   final String title;
//   final List<CheapestProduct>? cheapestProduct;
//   final VoidCallback onClick;
//   const CheapestProductLayout(
//       {super.key,
//       this.cheapestProduct,
//       required this.onClick,
//       required this.title});
//
//   @override
//   State<StatefulWidget> createState() => _CheapestProductLayout();
// }
//
// class _CheapestProductLayout extends State<CheapestProductLayout> {
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       child: Container(
//         child: SafeArea(
//             child: Padding(
//           padding: EdgeInsets.all(10),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 widget.title,
//                 style: TextStyle(
//                     fontSize: Fontsize.normal1,
//                     fontFamily: 'Ubuntu',
//                     fontWeight: FontWeight.w500),
//               ),
//               const SizedBox(
//                 height: 10,
//               ),
//               InkWell(
//                 child: Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Expanded(
//                         child: Container(
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(20),
//                             ),
//                             child: card(
//                               widget.cheapestProduct?[0].name,
//                               widget.cheapestProduct?[0].image,
//                               getweightString(index: 0),
//                               widget.cheapestProduct?[0].marketPrice.toString(),
//                               widget.cheapestProduct?[0].price.toString(),
//                               widget.cheapestProduct?[0].maxWeightUnit
//                                   .toString(),
//                               widget.cheapestProduct?[0].offer ?? "0.0",
//                               widget.cheapestProduct?[0].active ?? false,
//                             )),
//                       ),
//                       SizedBox(
//                         width: 10,
//                       ),
//                       Expanded(
//                         child: Container(
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(20),
//                             ),
//                             child: card(
//                               widget.cheapestProduct?[1].name,
//                               widget.cheapestProduct?[1].image,
//                               getweightString(index: 1),
//                               widget.cheapestProduct?[1].marketPrice.toString(),
//                               widget.cheapestProduct?[1].price.toString(),
//                               widget.cheapestProduct?[1].maxWeightUnit
//                                   .toString(),
//                               widget.cheapestProduct?[1].offer ?? "0.0",
//                               widget.cheapestProduct?[1].active ?? false,
//                             )),
//                       ),
//                       SizedBox(
//                         width: 10,
//                       ),
//                       Expanded(
//                         child: Container(
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(20),
//                             ),
//                             child: getThrid()),
//                       )
//                     ]),
//                 onTap: () {
//                   widget.onClick();
//                 },
//               )
//             ],
//           ),
//         )),
//       ),
//       onTap: () {},
//     );
//   }
//
//   String getweightString({required int index}) {
//     var product = widget.cheapestProduct?[index];
//     if (product == null) return ''; // handle case where product is null
//
//     String weightRange = (product.minWeight == 0.0)
//         ? "${product.maxWeight}"
//         : "(${product.minWeight} - ${product.maxWeight})";
//
//     return product.piece != null
//         ? "${product.piece} pieces $weightRange"
//         : weightRange;
//   }
//
//   String getweightString1({required int index}) {
//     String returnStr = widget.cheapestProduct?[index].piece != null
//         ? "${widget.cheapestProduct?[index].piece} pieces (${widget.cheapestProduct?[index].minWeight} - ${widget.cheapestProduct?[index].maxWeight})"
//         : widget.cheapestProduct?[index].minWeight == 0.0
//         ? "${widget.cheapestProduct?[index].maxWeight}"
//         : "(${widget.cheapestProduct?[index].minWeight} - ${widget.cheapestProduct?[index].maxWeight})";
//     return returnStr;
//   }
//
//   getThrid() {
//     if ((widget.cheapestProduct?.length ?? 0) > 2) {
//       return card(
//         widget.cheapestProduct?[2].name,
//         widget.cheapestProduct?[2].image,
//         getweightString(index: 2),
//         widget.cheapestProduct?[2].marketPrice.toString(),
//         widget.cheapestProduct?[2].price.toString(),
//         widget.cheapestProduct?[2].maxWeightUnit.toString(),
//         widget.cheapestProduct?[2].offer ?? "0.0",
//         widget.cheapestProduct?[2].active ?? false,
//       );
//     } else {
//       return Container();
//     }
//   }
//
//   card(String? name, String? image, String? maxWeight, String? marketPrice,
//       String? price, String? maxWeightUnit, String? coin,bool isActive) {
//     return Container(
//       decoration: BoxDecoration(
//         // borderRadius: BorderRadius.only(
//         //     topLeft: Radius.circular(11),
//         //     topRight: Radius.circular(11),
//         //     bottomLeft: Radius.circular(17),
//         //     bottomRight: Radius.circular(17)
//         // ),
//         border: Border.all(
//           color: AppColors.antiFlashWhite,
//           width: 1.0,
//         ),
//       ),
//       child: Column(
//         children: [
//           // Common.rewardsCoin(coin),
//           Padding(
//             padding: EdgeInsets.all(4),
//             child: Container(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Stack(
//                     children: [
//                       ClipRRect(
//                         borderRadius: BorderRadius.circular(10),
//                         child: CachedNetworkImage(
//                           width: (MediaQuery.of(context).size.width * 0.5),
//                           imageUrl: image ?? "",
//                           height: (MediaQuery.of(context).size.height * 0.13),
//                           placeholder: (context, url) => const Center(
//                             child: CircularProgressIndicator(
//                               color: AppColors.main,
//                             ),
//                           ),
//                           errorWidget: (context, url, error) =>
//                               Image.asset(
//                                 'assets/images/place_holder.png',
//                                 width: 30,
//                                 height: 30,
//                                 fit: BoxFit.fill,
//                               ),
//                           fit: BoxFit.fill,
//                         ),
//                       ),
//                       Stack(
//                         alignment: Alignment.center,
//                         children: [
//                           ClipRRect(
//                             borderRadius:
//                                 BorderRadius.only(topLeft: Radius.circular(10)),
//                             child: Image.asset(
//                               'assets/images/ic_discount_green_bg.png',
//                               width: 30,
//                               height: 30,
//                               fit: BoxFit.fill,
//                             ),
//                           ),
//                           Text(
//                             coin!.replaceAll("off", ""),
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                             style: const TextStyle(
//                                 color: AppColors.white,
//                                 fontSize: Fontsize.normal1_1,
//                                 fontFamily: 'Ubuntu',
//                                 fontWeight: FontWeight.w700),
//                           ),
//                         ],
//                       )
//                     ],
//                   ),
//                   Text(
//                     name ?? "",
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                     style: const TextStyle(
//                         fontSize: Fontsize.normal1_1,
//                         fontFamily: 'Ubuntu',
//                         fontWeight: FontWeight.w700),
//                   ),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       Text(
//                         "$maxWeight ", //${ widget.cheapestProduct?[0] }",
//                         style: const TextStyle(
//                             color: AppColors.sonic_silver,
//                             fontSize: Fontsize.normal2_2,
//                             fontFamily: 'Ubuntu',
//                             fontWeight: FontWeight.w400),
//                       ),
//                       Text(
//                         "$maxWeightUnit", //${ widget.cheapestProduct?[0] }",
//                         style: const TextStyle(
//                             color: AppColors.grey,
//                             fontSize: Fontsize.normal2_2,
//                             fontFamily: 'Ubuntu',
//                             fontWeight: FontWeight.normal),
//                       )
//                     ],
//                   ),
//                   Row(
//                     children: [
//                       Text(
//                         "₹$price ",
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                         style: const TextStyle(
//                             color: AppColors.black,
//                             fontSize: Fontsize.normal1_1,
//                             fontFamily: 'Ubuntu',
//                             fontWeight: FontWeight.w500),
//                       ),
//                       Text(
//                         "₹$marketPrice ",
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                         style: const TextStyle(
//                             decorationColor: AppColors.sonic_silver,
//                             decoration: TextDecoration.lineThrough,
//                             color: AppColors.sonic_silver,
//                             fontSize: Fontsize.normal1_1,
//                             fontFamily: 'Ubuntu',
//                             fontWeight: FontWeight.w500),
//                       ),
//                     ],
//                   ),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       const SizedBox(
//                         height: 5,
//                         width: 5,
//                       ),
//                       InkWell(
//                         onTap: () {
//                           if (isActive) {
//                             // Replace with your actual add to cart logic
//                             // bloc.addToCart(AddToCartRequest(
//                             //   item: ItemRequest(productId: product.productId),
//                             // ));
//                           }
//                         },
//                         child: Container(
//                           width: double.infinity,
//                           decoration: BoxDecoration(
//                             color: (isActive)
//                                 ? AppColors.main
//                                 : AppColors.greyLight6,
//                             borderRadius: BorderRadius.circular(4),
//                             border: Border.all(
//                               color: (isActive)
//                                   ? AppColors.main
//                                   : AppColors.greyLight6,
//                             ),
//                           ),
//                           padding: const EdgeInsets.symmetric(vertical: 8),
//                           child: Center(
//                             child: Text(
//                               "ADD",
//                               style: TextStyle(
//                                 color: (isActive)
//                                     ? AppColors.white
//                                     : AppColors.grey,
//                                 fontSize: Fontsize.normal2,
//                                 fontFamily: 'Ubuntu',
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   )
//                   // Row(
//                   //   mainAxisAlignment: MainAxisAlignment.start,
//                   //   children: [
//                   //     const SizedBox(
//                   //       height: 5,
//                   //       width: 5,
//                   //     ),
//                   //     Flexible(
//                   //         child: Column(
//                   //       crossAxisAlignment: CrossAxisAlignment.start,
//                   //       children: [
//                   //         Container(
//                   //           padding: const EdgeInsets.only(
//                   //               left: 2, top: 2, right: 2, bottom: 0),
//                   //           child: Row(
//                   //             mainAxisAlignment: MainAxisAlignment.end,
//                   //             children: [
//                   //               /*Flexible(
//                   //                       child: Wrap(
//                   //                         crossAxisAlignment: WrapCrossAlignment.end,
//                   //                         children: [
//                   //                           Text( "₹$marketPrice ",
//                   //                             maxLines: 1,
//                   //                             overflow: TextOverflow.ellipsis,
//                   //                             style: const TextStyle(
//                   //                                 decoration: TextDecoration.lineThrough,
//                   //                                 fontSize: Fontsize.normal2,
//                   //                                 fontFamily: 'Ubuntu',
//                   //                                 fontWeight: FontWeight.w400),
//                   //                           ),
//                   //                           Text( "₹$price ",
//                   //                             maxLines: 1,
//                   //                             overflow: TextOverflow.ellipsis,
//                   //                             style: const TextStyle(
//                   //                                 color: AppColors.main,
//                   //                                 fontSize: Fontsize.normal1_1,
//                   //                                 fontFamily: 'Ubuntu',
//                   //                                 fontWeight: FontWeight.w500),
//                   //                           )
//                   //                         ],
//                   //                       )
//                   //                   ),*/
//                   //             ],
//                   //           ),
//                   //         ),
//                   //       ],
//                   //     ))
//                   //   ],
//                   // ),
//                 ],
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }