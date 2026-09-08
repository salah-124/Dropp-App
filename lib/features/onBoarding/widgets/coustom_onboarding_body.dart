import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class CoustomOnboardingBody extends StatelessWidget {
  const CoustomOnboardingBody({
    super.key,
    required this.image,
    required this.text1,
    required this.text2,
  });
  final String image;
  final String text1;
  final String text2;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Gap(70),
          Image.asset(
            image,
            fit: BoxFit.cover,
            height: 530,
            width: double.infinity,
          ),
          Text(
            text1,
            style: TextStyle(
              color: AppColors.cW,
              fontSize: 30,
              fontWeight: FontWeight.w900,
            ),
          ),
          Text(
            text2,
            style: TextStyle(
              color: AppColors.cW,
              fontSize: 23,
              fontWeight: FontWeight.w300,
            ),
          ),
        ],
      ),
    );
  }
}
