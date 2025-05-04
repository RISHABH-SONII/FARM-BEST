
import 'package:flutter/cupertino.dart';

import '../../../model/packages/packages_response.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/common.dart';
import '../../../utils/font_size.dart';

class OfferForYouCard extends StatelessWidget{
  final Color borderColor;
  final Color upperViewColor;
  final Plans? packagesData;
  final bool? showPrice;
  final bool? showDescription;

  const OfferForYouCard({super.key, required this.upperViewColor, this.packagesData, required this.borderColor, this.showPrice, this.showDescription = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: Common.getBoxDecoration(upperViewColor, 10.0,  borderColor),
      child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                      child: Container(
                        padding: EdgeInsets.all(6),
                        child: Text(showDescription==true ? packagesData?.description??"" : packagesData?.displayTitle??"",
                            style: const TextStyle(
                                fontSize: Fontsize.normal1,
                                fontFamily: 'Ubuntu',
                                fontWeight: FontWeight.w500)),
                      )
                  ),
                  SizedBox(width: 10),
                  Visibility(
                    visible: showPrice==true,
                      child: Row(
                        children: [
                          Visibility(
                            visible: packagesData?.originalPrice!=null ? true : false,
                            child: Text( packagesData?.originalPrice != null ? "₹${packagesData?.originalPrice}" : "",
                                textAlign: TextAlign.left,
                                style: const TextStyle(
                                    decoration: TextDecoration.lineThrough,
                                    fontSize: Fontsize.normal1,
                                    fontFamily: 'Ubuntu',
                                    fontWeight: FontWeight.bold)),
                          ),
                          SizedBox(width: 2,),
                          Text("₹${packagesData?.amount}",
                              textAlign: TextAlign.left,
                              style: const TextStyle(
                                  color: AppColors.main,
                                  fontSize: Fontsize.normal1,
                                  fontFamily: 'Ubuntu',
                                  fontWeight: FontWeight.bold)),
                        ],
                      )
                  )
                  /*const Visibility(
                      visible: false,
                      child: Text("/ month",
                          textAlign: TextAlign.left,
                          style: TextStyle(
                              color: AppColors.grey,
                              fontSize: Fontsize.normal1,
                              fontFamily: 'Ubuntu',
                              fontWeight: FontWeight.normal))
                  )*/
                ],
              ),
            ],
          )
      ),
    );
  }
}