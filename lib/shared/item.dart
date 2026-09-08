import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/shared/coustom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class Item extends StatelessWidget {
  const Item({
    super.key,
    required this.image,
    required this.title,
    required this.subTitle,
    required this.price,
  });
  final String image;
  final String title;
  final String subTitle;
  final String price;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: EdgeInsets.only(right: 10),
          width: 200,
          height: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Color(0xffF6F6F6),
            image: DecorationImage(
              image: NetworkImage(image),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Gap(10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CoustomText(
                text: title,
                color: AppColors.cW,
                size: 15,
                weight: FontWeight.w900,
              ),
              // Gap(15),
              CoustomText(
                text: subTitle,
                color: Colors.grey,
                size: 12,
                weight: FontWeight.w900,
              ),
              CoustomText(
                text: price,
                color: AppColors.cW,
                size: 15,
                weight: FontWeight.w900,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
