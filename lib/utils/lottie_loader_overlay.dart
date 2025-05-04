
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LottieLoaderOverlay extends StatefulWidget {
  @override
  _LottieLoaderOverlayState createState() => _LottieLoaderOverlayState();
}

class _LottieLoaderOverlayState extends State<LottieLoaderOverlay> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black54,
      child: Center(
        child: Lottie.asset(
          'assets/lottie/loader.json', // Replace with your Lottie animation file path
          width: 200,
          height: 200,
        ),
      ),
    );
  }
}
