
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:bakulfresh/utils/constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../utils/font_size.dart';

class LogoutScreen extends StatefulWidget {
  final ValueChanged<bool>? action;
  LogoutScreen({required this.action});

  @override
  State<StatefulWidget> createState() => _LogoutScreen();
}

class _LogoutScreen extends State<LogoutScreen> {
  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        Container(
          color: AppColors.transparent1,
          child: SafeArea(
            child: Container(
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                ),
                color: AppColors.greyLight,
              ),
              child: Center(
                child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.all(10),
                      child: Column(
                        children: [
                          SizedBox(height: 20,),
                          const Text(Constants.are_you_sure,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: Fontsize.heading,
                                  fontFamily: 'Ubuntu',
                                  fontWeight: FontWeight.w500)),
                          SizedBox(height: 25,),
                          Container(
                            child: Row(
                              children:  [
                                Expanded(
                                  child: InkWell(
                                    child: const Text(Constants.cancel,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            fontSize: Fontsize.normal1,
                                            color: Colors.red,
                                            fontFamily: 'Ubuntu',
                                            fontWeight: FontWeight.normal)),
                                    onTap: (){
                                      Navigator.pop(context);
                                    },
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    child:  const Row(
                                      children: [
                                        SizedBox(width: 50,),
                                        Text(Constants.confirm,
                                            textAlign: TextAlign.right,
                                            style: TextStyle(
                                                fontSize: Fontsize.normal1,
                                                color: Colors.red,
                                                fontFamily: 'Ubuntu',
                                                fontWeight: FontWeight.normal)),
                                      ],
                                    ),
                                    onTap: (){
                                      widget.action!(true);
                                    },
                                  ),
                                )
                              ],
                            ),
                          ),
                          SizedBox(height: 20,),
                        ],
                      ),
                    )),
              ),
            ),
          ),
        )
      ],
    );
  }


}
