
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'font_size.dart';

class GenericButtonWhite extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double? width;

  const GenericButtonWhite({
    required this.text,
    required this.onPressed,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      child: OutlinedButton(
        onPressed: onPressed,
        style: ButtonStyle(
          // Customize the button style here
          backgroundColor: MaterialStateProperty.all<Color>(AppColors.white),
          textStyle: MaterialStateProperty.all<TextStyle>(
            TextStyle(fontSize: 18, color: AppColors.main),
          ),
          padding: MaterialStateProperty.all<EdgeInsets>(
            EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          ),
          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25.0),
            ),
          ),
          side: MaterialStateProperty.all(BorderSide(color: AppColors.main)),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: AppColors.main,
            fontSize: Fontsize.normal,
            fontWeight: FontWeight.bold,
            fontFamily: 'Ubuntu',
          ),
        ),
      ),
    );
  }
}