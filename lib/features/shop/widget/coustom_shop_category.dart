import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/shared/coustom_text.dart';
import 'package:flutter/material.dart';

class CoustomShopCategory extends StatelessWidget {
  const CoustomShopCategory({
    super.key,
    required this.text,
    required this.onTap,

    required this.isActive,
  });
  final bool isActive;
  final String text;
  final void Function() onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(right: 5),
        width: 90,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: isActive ? AppColors.cW : Colors.white.withValues(alpha: .12),
          border: Border.all(color: Colors.white.withValues(alpha: .3)),
        ),
        child: Center(
          child: CoustomText(
            text: 'All',
            color: isActive ? AppColors.cB : Colors.grey,
            size: 24,
            weight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}
