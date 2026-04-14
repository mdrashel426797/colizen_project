import 'package:colizen/view/splash-screen/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'get_api/get_api.dart';

void main(){
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: " projects",
      theme: ThemeData(primaryColor: Colors.green),
      home: SplashScreen(),
      //home: GetApi(),
    );
  }
}
