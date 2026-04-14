import 'dart:async';

import 'package:colizen/utils/AppImage/AppImage.dart';
import 'package:colizen/view/onbording_screen/onbording_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}
class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(Duration(seconds: 3),() => Get.to(OnbordingScreen()),);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Image.asset(
              AppImage.splashscreen,
              height: 160,
              width: 160,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 150),
          const SpinKitFadingCircle(
            color: Colors.black,
            size: 60.60,
          ),
        ],
      ),
    );
  }
}
