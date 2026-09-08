import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/shared/coustom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/svg.dart';

class CoustomIconButtonBar extends StatelessWidget {
  const CoustomIconButtonBar({
    super.key,
    required this.icon,
    required this.text,
    required this.isActive, required this.onTap,
  });
  final void Function() onTap;
  final bool isActive;
  final String icon;
  final String text;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            icon,
            color: isActive ? AppColors.cW : Colors.grey.shade500,
            width: 3,
            height: 25,
          ),
          Gap(5),
          CoustomText(
            text: text,
            color: isActive ? AppColors.cW : Colors.grey.shade500,
            size: 15,
            weight: FontWeight.w500,
          ),
        ],
      ),
    );
  }
}
