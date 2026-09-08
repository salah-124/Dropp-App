import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:flutter/material.dart';

class CoustomSkipButton extends StatelessWidget {
  const CoustomSkipButton({super.key, required this.onTap});
  final void Function() onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 70,
        height: 55,
        decoration: BoxDecoration(
          color: AppColors.cW,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Center(
          child: Text(
            'Skip',
            style: TextStyle(
              color: AppColors.cB,
              fontSize: 25,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ),
    );
  }
}
