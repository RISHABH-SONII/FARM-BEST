
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:bakulfresh/utils/constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'font_size.dart';

class GenericButtonGoToCart extends StatelessWidget {
  final String? leftString;
  final Container? leftContainer;
  final String right;
  final VoidCallback onPressed;
  final double? width;

  const GenericButtonGoToCart({
    required this.leftString,
    required this.leftContainer,
    required this.right,
    required this.onPressed,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ButtonStyle(
          // Customize the button style here
          backgroundColor: MaterialStateProperty.all<Color>(AppColors.main.withOpacity(.6)),
          textStyle: MaterialStateProperty.all<TextStyle>(
            TextStyle(fontSize: 18, color: Colors.white),
          ),
          // padding: MaterialStateProperty.all<EdgeInsets>(
          //   EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          // ),
          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25.0),
            ),
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 5),
            Row(
              children: [
                Expanded(
                  child: decideAndShow(),
                ),
                Text(
                  right,
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: Fontsize.normal1,
                    fontWeight: FontWeight.normal,
                    fontFamily: 'Ubuntu',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5)
          ],
        )
      ),
    );
  }
  
  decideAndShow(){
    if(leftString == null){
      if(leftContainer != null) {
        return leftContainer;
      }
    }
    if(leftString != null){
      if(leftContainer == null) {
        return Text(
          leftString ?? "",
          style: const TextStyle(
            color: AppColors.white,
            fontSize: Fontsize.normal1,
            fontWeight: FontWeight.normal,
            fontFamily: 'Ubuntu',
          ),
        );
      }
    }
    return const Text("-");
  }
  
}