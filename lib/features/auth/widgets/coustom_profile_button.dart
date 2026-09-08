import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/shared/coustom_long_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class CoustomProfileButton extends StatelessWidget {
  const CoustomProfileButton({
    super.key,
    required this.title,
    required this.buttonWidget,
  });
  final String title;
  final Widget buttonWidget;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 75,
      decoration: BoxDecoration(
        color: AppColors.cW,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Gap(20),
          CoustomLongText(
            text: title,
            color: AppColors.cB,
            size: 25,
            weight: FontWeight.w900,
          ),
          Spacer(),
          buttonWidget,
          Gap(10),
        ],
      ),
    );
  }
}
