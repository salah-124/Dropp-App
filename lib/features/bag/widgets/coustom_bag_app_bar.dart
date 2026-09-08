import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/shared/coustom_text.dart';
import 'package:flutter/material.dart';

class CoustomBagAppBar extends StatelessWidget {
  const CoustomBagAppBar({super.key, required this.itemCount});
  final int itemCount;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CoustomText(
          text: 'My Bag',
          color: AppColors.cW,
          size: 30,
          weight: FontWeight.w900,
        ),
        CoustomText(
          text: '$itemCount item',
          color: Colors.grey,
          size: 22,
          weight: FontWeight.w900,
        ),
      ],
    );
  }
}
