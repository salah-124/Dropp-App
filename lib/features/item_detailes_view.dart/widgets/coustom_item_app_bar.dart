import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/shared/coustom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CoustomItemAppBar extends StatelessWidget {
  const CoustomItemAppBar({super.key, required this.searchButton, required this.itemName});
  final void Function() searchButton;
  final String itemName;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(
            CupertinoIcons.back,
            color: AppColors.cW,
            size: 30,
            weight: 3,
          ),
        ),
        CoustomText(
          text:itemName ,
          color: AppColors.cW,
          size: 23,
          weight: FontWeight.w600,
        ),
        IconButton(
          onPressed: searchButton,
          icon: Icon(
            CupertinoIcons.search,
            color: AppColors.cW,
            size: 30,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
