import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/shared/coustom_long_text.dart';
import 'package:dropp_app/shared/coustom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class CoustomDeliveryDetailes extends StatelessWidget {
  const CoustomDeliveryDetailes({
    super.key,
    required this.name,
    required this.email,
    required this.address,
    required this.deliverMethod,
  });
  final String name;
  final String email;
  final String address;
  final String deliverMethod;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CoustomLongText(
          text: 'Delivery Details',
          color: AppColors.cW,
          size: 28,
          weight: FontWeight.w900,
        ),
        Gap(30),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          width: 400,
          height: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.cW),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CoustomLongText(
                text: name,
                color: AppColors.cW,
                size: 20,
                weight: FontWeight.w600,
              ),
              Gap(15),
              CoustomLongText(
                text: email,
                color: AppColors.cW,
                size: 20,
                weight: FontWeight.w600,
              ),
              Gap(15),
              CoustomLongText(
                text: address,
                color: AppColors.cW,
                size: 20,
                weight: FontWeight.w600,
              ),
              Gap(15),
              CoustomLongText(
                text: deliverMethod,
                color: AppColors.cW,
                size: 20,
                weight: FontWeight.w600,
              ),
              Gap(15),
            ],
          ),
        ),
      ],
    );
  }
}
