import 'package:ecommerce_footware/MyApp.dart';
import 'package:ecommerce_footware/core/constants/appTheme.dart';
import 'package:ecommerce_footware/core/utils/text/customText.dart';
import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final Color? color;

  const PrimaryButton({
    super.key,
    required this.text,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: color ?? AppColors.primaryBlue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        child: AppText(
          text,
          size: 16,
          weight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }
}
