
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../model/supplyChain/cart_list_response.dart';
import '../../../model/supplyChain/promotion_request.dart';
import '../../../utils/common.dart';
import '../../../utils/constants.dart';
import '../../../utils/font_size.dart';
import '../../utils/generic_button_white.dart';


class AnnouncementLayout extends StatefulWidget{
  final String? message;
  const AnnouncementLayout({
    super.key,
    required this.message
  });

  @override
  State<StatefulWidget> createState() => _AnnouncementLayout();
}

class _AnnouncementLayout extends State<AnnouncementLayout>{

  @override
  Widget build(BuildContext context) {

    return Container(
      color: AppColors.white,
      child: SafeArea(
        child: Container(
          child: Padding(
            padding: EdgeInsets.all(30),
            child: Column(
              children: [
                const SizedBox(height: 20,),
                Image.asset(
                  'assets/images/farmsbest.png',
                  width: 100,
                  height: 100,
                ),
                const SizedBox(height: 10,),
                const Text( Constants.importantAnnouncement,
                  style: TextStyle(
                      decoration: TextDecoration.none,
                      color: AppColors.main,
                      fontSize: Fontsize.normal,
                      fontFamily: 'Ubuntu',
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 15,),
                //Text( widget.message??"",
                Expanded(
                    child: Text( widget.message??"",
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          decoration: TextDecoration.none,
                          color: AppColors.grey,
                          fontSize: Fontsize.normal1,
                          fontFamily: 'Ubuntu',
                          fontWeight: FontWeight.normal),
                    )
                ),
                const SizedBox(height: 10,),
                GenericButtonWhite(
                  text: Constants.OkGotIt,
                  onPressed: (){
                    SystemNavigator.pop();
                  },
                  width: null,
                ),
              ],
            ),
          )
        )
      ),
    );
  }

}
