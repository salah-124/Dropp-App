import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/shared/coustom_long_text.dart';
import 'package:dropp_app/shared/coustom_text.dart';
import 'package:flutter/material.dart';

class CoustomButton extends StatelessWidget {
  const CoustomButton({super.key, required this.title, required this.onTap});
  final String title;
  final void Function() onTap;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 200,
          height: 60,
          decoration: BoxDecoration(
            color: AppColors.cW,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Center(
            child: CoustomLongText(
              text: title,
              color: AppColors.cB,
              size: 27,
              weight: FontWeight.w900,
            ),
          ),
        ),
      ),
    );
  }
}
