import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/shared/coustom_long_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CoustomReviewpayAppBar extends StatelessWidget {
  const CoustomReviewpayAppBar({super.key, required this.onPressed});
  final void Function() onPressed;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: onPressed,
          icon: Icon(CupertinoIcons.back, size: 30, color: AppColors.cW),
        ),
        SizedBox(width: 75),
        CoustomLongText(
          text: 'Review & Pay',
          color: AppColors.cW,
          size: 28,
          weight: FontWeight.w900,
        ),
      ],
    );
  }
}
