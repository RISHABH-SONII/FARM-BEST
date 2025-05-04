
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:bakulfresh/utils/constants.dart';
import 'package:bakulfresh/utils/generic_button.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../utils/font_size.dart';
import '../../../utils/generic_button_white.dart';


class RemoveMembershipPopup extends StatefulWidget{
  final String message;
  final ValueChanged<bool> yes;
  const RemoveMembershipPopup({
    required this.message, required this.yes,
  });

  @override
  State<StatefulWidget> createState() => _RemoveMembershipPopup();
}

class _RemoveMembershipPopup extends State<RemoveMembershipPopup>{

  @override
  Widget build(BuildContext context) {

    return Wrap(
        children: [
          Container(
              child: Padding(
                padding: EdgeInsets.all(10),
                child: Column(
                  children: [
                    const SizedBox(height: 20,),
                    Text( Constants.DoYouWantToRemove,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          decoration: TextDecoration.none,
                          fontSize: Fontsize.heading1,
                          fontFamily: 'Ubuntu',
                          fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 15,),
                    Text( widget.message??"",
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          decoration: TextDecoration.none,
                          color: AppColors.grey,
                          fontSize: Fontsize.normal1,
                          fontFamily: 'Ubuntu',
                          fontWeight: FontWeight.normal),
                    ),
                    const SizedBox(height: 15,),
                    Row(
                      children: [
                        Expanded(
                          child: Center(
                            child: GenericButtonWhite(
                              text: Constants.yes,
                              onPressed: (){
                                widget.yes(true);
                                Navigator.pop(context);
                              },
                              width: (MediaQuery.of(context).size.width * 0.28),
                            ),
                          ),
                        ),
                        Expanded(
                            child: Center(
                              child: GenericButton(
                                text: Constants.no,
                                onPressed: (){
                                  Navigator.pop(context);
                                },
                                width: (MediaQuery.of(context).size.width * 0.28),
                                enable: true,
                              ),
                            )
                        ),
                      ],
                    ),
                    const SizedBox(height: 55,),
                  ],
                ),
              )
          ),
        ]
    );
  }

}
