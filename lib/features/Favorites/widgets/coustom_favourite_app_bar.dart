import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/shared/coustom_text.dart';
import 'package:flutter/material.dart';

class CoustomFavouriteAppBar extends StatelessWidget {
  const CoustomFavouriteAppBar({super.key, required this.clearButton});
final void Function() clearButton;
  @override
  Widget build(BuildContext context) {
    return  Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CoustomText(
                  text: 'Favorites',
                  color: AppColors.cW,
                  size: 30,
                  weight: FontWeight.w900,
                ),
                GestureDetector(onTap:clearButton ,
                  child: CoustomText(
                    text: 'Clear',
                    color: Colors.grey,
                    size: 22,
                    weight: FontWeight.w900,
                  ),
                ),
              ],
            );
  }
}