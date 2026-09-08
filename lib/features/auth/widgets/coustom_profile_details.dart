import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/shared/coustom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class CoustomProfileDetails extends StatelessWidget {
  const CoustomProfileDetails({
    super.key,
    required this.image,
    required this.name,
    required this.address,
  });
  final String image;
  final String name;
  final String address;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.cW, width: 2),
          ),
          child: CircleAvatar(radius: 40, backgroundImage: AssetImage(image)),
        ),
        Gap(25),
        CoustomText(
          text: name,
          color: AppColors.cW,
          size: 20,
          weight: FontWeight.w900,
        ),
        CoustomText(
          text: address,
          color: Colors.grey,
          size: 20,
          weight: FontWeight.w600,
        ),
      ],
    );
  }
}
