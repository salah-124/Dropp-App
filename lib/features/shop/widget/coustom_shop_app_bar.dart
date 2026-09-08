import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/shared/coustom_text.dart';
import 'package:flutter/cupertino.dart';

class CoustomShopAppBar extends StatelessWidget {
  const CoustomShopAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CoustomText(
          text: 'Shop',
          color: AppColors.cW,
          size: 28,
          weight: FontWeight.w900,
        ),
      ],
    );
  }
}
