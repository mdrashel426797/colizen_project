import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ChamraImage extends StatelessWidget {
  final IconData? icon;
  final String title;


  const ChamraImage({super.key,  required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 106,
      width: 105,
      decoration: BoxDecoration(
        border: BoxBorder.all(color: Colors.white70,width: 1.5),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        //crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Icon(icon)),
          SizedBox(height: 5,),
          Center(child: Text(title))
        ],
      ),
    );
  }
}
