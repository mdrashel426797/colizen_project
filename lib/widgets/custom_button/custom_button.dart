import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final double? height;
  final double? weight;
  final Color? color;
  final String title;
  final  Color? textColor;
  final  void Function()? onTap;

  const CustomButton({
    super.key,
    this.height,
    this.weight,
    this.color,
    required this.title, this.textColor, this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: height ?? 60,
        width: weight ?? double.maxFinite,
        decoration: BoxDecoration(color: color ?? Colors.white,
        borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              color: textColor ?? Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
