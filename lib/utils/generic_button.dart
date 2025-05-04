
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'font_size.dart';

class GenericButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double? width;
  final bool enable;
  double radius;
  double fontSize;

  GenericButton({super.key,
    required this.text,
    required this.onPressed,
    required this.width,
    required this.enable,
    this.radius = 25.0,
    this.fontSize = Fontsize.normal1,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ButtonStyle(
          // Customize the button style here
          backgroundColor: MaterialStateProperty.all<Color>( enable? AppColors.main.withOpacity(.6) : AppColors.greyLight2),
          textStyle: MaterialStateProperty.all<TextStyle>(
            TextStyle(fontSize: 18, color: Colors.white),
          ),
          padding: MaterialStateProperty.all<EdgeInsets>(
            EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          ),
          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius),
            ),
          ),
          elevation: MaterialStateProperty.all(1)
        ),
        child: Column(
          children: [
            Text(
              text,
              style: TextStyle(
                color: AppColors.white,
                fontSize: fontSize,
                fontWeight: FontWeight.w500,
                fontFamily: 'Ubuntu',
              ),
            ),
          ],
        ),
      ),
    );
  }
}