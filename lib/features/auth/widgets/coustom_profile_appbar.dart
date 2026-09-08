import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/shared/coustom_long_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CoustomProfileAppbar extends StatelessWidget {
  const CoustomProfileAppbar({super.key, required this.text, this.width = 60});
  final String text;
  final double? width;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(
            CupertinoIcons.back,
            fontWeight: FontWeight.w900,
            color: AppColors.cW,
          ),
        ),
         SizedBox(width: width),
        CoustomLongText(
          text: text,
          color: AppColors.cW,
          size: 25,
          weight: FontWeight.w900,
        ),
      ],
    );
  }
}
