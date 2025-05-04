
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'font_size.dart';

class GenericButtonRectangle extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double? width;
  final bool enable;

  const GenericButtonRectangle({
    required this.text,
    required this.onPressed,
    required this.width,
    required this.enable,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ButtonStyle(
          // Customize the button style here
          backgroundColor: MaterialStateProperty.all<Color>( enable? AppColors.main : AppColors.main.withOpacity(0.0)),
          textStyle: MaterialStateProperty.all<TextStyle>(
            TextStyle(fontSize: 18, color: Colors.white),
          ),
          padding: MaterialStateProperty.all<EdgeInsets>(
            EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          ),
          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25.0),
            ),
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 5),
            Text(
              text,
              style: const TextStyle(
                color: AppColors.white,
                fontSize: Fontsize.normal,
                fontWeight: FontWeight.bold,
                fontFamily: 'Ubuntu',
              ),
            ),
            const SizedBox(height: 5),
          ],
        ),
      ),
    );
  }
}