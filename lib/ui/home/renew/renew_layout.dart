
import 'package:bakulfresh/model/home/home_response.dart';
import 'package:bakulfresh/ui/home/home_state.dart';
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:flutter/material.dart';

import '../../../utils/AudioPlayerService.dart';
import '../../../utils/common.dart';
import '../../../utils/constants.dart';
import '../../../utils/font_size.dart';
import '../../../utils/mixpanel_controller.dart';


class RenewLayout extends StatefulWidget{
  final SuccessHome successHome;
  final VoidCallback onClicked;
  const RenewLayout({super.key, required this.successHome, required this.onClicked, });

  @override
  State<StatefulWidget> createState() => _RenewLayout();
}

class _RenewLayout extends State<RenewLayout>{

  @override
  Widget build(BuildContext context) {

    return InkWell(
      child: Card(
        color: AppColors.FFE5EA,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10), // Adjust the radius for rounded corners
        ),
        margin: EdgeInsets.all(4),
        elevation: 0,
        child: Container(
          padding: EdgeInsets.all(0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/ic_time_to_renew.png',
                width: 130,
                height: 70,
                fit: BoxFit.fitWidth,
              ),
              Expanded(
                  child:Container(
                    padding: EdgeInsets.only( top: 5, bottom: 5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          text: TextSpan(
                            style: DefaultTextStyle.of(context).style,
                            children: <TextSpan>[
                              TextSpan(
                                text: 'Added next membership in your cart , renew through cart and get more discount ',
                                style: TextStyle(
                                    color: Colors.black,
                                    fontFamily: 'Ubuntu',
                                    fontWeight: FontWeight.bold),
                              ),
                              /*TextSpan(
                          text: 'to Renew Your ',
                          style: TextStyle(
                              color: Colors.black,
                              fontFamily: 'Ubuntu',
                              fontWeight: FontWeight.bold),
                        ),
                        TextSpan(
                          text: 'Membership ',
                          style: TextStyle(
                              color: AppColors.main,
                              fontFamily: 'Ubuntu',
                              fontWeight: FontWeight.bold),
                        ),*/
                            ],
                          ),
                        ),
                        Text( widget.successHome.homeResponse.data?.renewBannerText??"",
                          style: const TextStyle(
                              color: AppColors.grey,
                              fontSize: Fontsize.normal2,
                              fontFamily: 'Ubuntu',
                              fontWeight: FontWeight.bold),
                        )
                      ],
                    ),
                  )
              ),
              /*Image.asset(
                'assets/images/ic_viewmore_forward.png',
                width: 10,
                height: 10,
              ),*/
              SizedBox(width: 10,)
            ],
          ),
        ),
      ),
      onTap: (){
        widget.onClicked();
      },
    );
  }

}
