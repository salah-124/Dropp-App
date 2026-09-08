import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/shared/coustom_icon.dart';
import 'package:dropp_app/shared/coustom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CoustomHomeAppbar extends StatelessWidget {
  const CoustomHomeAppbar({super.key, required this.onPressed, required this.text});
  final String text;
final  void Function() onPressed;
  @override
  Widget build(BuildContext context) {
    return  Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CoustomText(
                  text: text,
                  color: AppColors.cW,
                  size: 30,
                  weight: FontWeight.w400,
                ),
                CoustomIcon(
                  icon: Icon(CupertinoIcons.bell),
                  onPressed: onPressed,
                  color: AppColors.cW,
                  size: 30,
                ),
              ],
            );
  }
}