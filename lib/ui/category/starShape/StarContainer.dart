

import 'dart:math';

import 'package:bakulfresh/utils/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class StarContainer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: StarPainter(),
    );
  }
}

class StarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = AppColors.main
      ..style = PaintingStyle.fill;

    Paint outlinePaint = Paint()
      ..color = Colors.white  // Color of the outline
      ..style = PaintingStyle.stroke  // Use stroke for outline
      ..strokeWidth = 2.0;  // Adjust the width of the outline

    double width = size.width;
    double height = size.height;
    double centerX = width / 2;
    double centerY = height / 2;

    Path path = Path();
    double radius = width / 2; // Adjust the size of the star
    var corners = 12;
    var depth = 0.8.toDouble();

    for (int i = 0; i < corners; i++) {
      double angle = 2 * i * pi / corners;
      double x = centerX + radius * cos(angle);
      double y = centerY + radius * sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }

      angle += pi / corners;
      x = centerX + radius * depth * cos(angle);
      y = centerY + radius * depth * sin(angle);
      path.lineTo(x, y);
    }

    path.close();

    canvas.drawPath(path, paint);
    canvas.drawPath(path, outlinePaint);

  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}