import 'package:flutter/material.dart';

class AppTextStyle {

  static Widget titleOne() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Hey Welcome back",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        const Text(
          "Login to your account",
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      ],
    );
  }





  static Widget titletwo({required String title, required String subtitle}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         Text(
          title,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
         Text(
          subtitle,
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      ],
    );
  }


}
