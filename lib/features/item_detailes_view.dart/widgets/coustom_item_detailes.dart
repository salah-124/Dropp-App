import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/shared/coustom_long_text.dart';
import 'package:dropp_app/shared/coustom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class CoustomItemDetailes extends StatelessWidget {
  const CoustomItemDetailes({
    super.key,
    required this.itemTitle,
    required this.itemSubTitle,
    required this.rating,
    required this.price,
    required this.desc,
  });
  final String itemTitle;
  final String itemSubTitle;
  final String rating;
  final String price;
  final String desc;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CoustomText(
              text: itemTitle,
              color: AppColors.cW,
              size: 22,
              weight: FontWeight.w700,
            ),
            Row(
              children: [
                RatingBar.builder(
                  unratedColor: Colors.grey,
                  initialRating: 3,
                  minRating: 1,
                  direction: Axis.horizontal,
                  allowHalfRating: true,
                  itemCount: 5,
                  itemSize: 20,
                  itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
                  itemBuilder: (context, _) =>
                      Icon(Icons.star, color: Colors.amber),
                  onRatingUpdate: (rating) {},
                ),
                CoustomText(
                  text: rating,
                  color: AppColors.cW,
                  size: 18,
                  weight: FontWeight.w700,
                ),
              ],
            ),
          ],
        ),
        Gap(10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CoustomText(
              text: itemSubTitle,
              color: Colors.grey,
              size: 18,
              weight: FontWeight.w700,
            ),
            CoustomLongText(
              text: price,
              color: AppColors.cW,
              size: 18,
              weight: FontWeight.w700,
            ),
          ],
        ),
        Gap(30),
        CoustomLongText(
          text: 'Description',
          color: AppColors.cW,
          size: 25,
          weight: FontWeight.w700,
        ),
        Gap(15),
        CoustomLongText(
          text: desc,
          color: Colors.grey,
          size: 18,
          weight: FontWeight.w700,
        ),
      ],
    );
  }
}
