import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/features/bag/widgets/coustom_bag_item.dart';
import 'package:dropp_app/shared/coustom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class CoustomOrderSummary extends StatelessWidget {
  const CoustomOrderSummary({
    super.key,
    required this.image,
    required this.title,
    required this.subTitle,
    required this.price,
    required this.amount,
    required this.onadd,
    required this.onMinus,
  });
  final String image;
  final String title;
  final String subTitle;
  final int amount;
  final String price;
  final void Function() onadd;
  final void Function() onMinus;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CoustomText(
          text: 'Order Summary',
          color: AppColors.cW,
          size: 28,
          weight: FontWeight.w900,
        ),
        Gap(20),
        CoustomBagItem(
          image: image,
          title: title,
          subTitle: subTitle,
          amount: amount,
          price: price,
          onadd: onadd,
          onminus: onMinus,
        ),
      ],
    );
  }
}
