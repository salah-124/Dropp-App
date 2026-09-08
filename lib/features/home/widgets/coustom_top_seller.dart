import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/shared/coustom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_gap/flutter_gap.dart';

class CoustomTopSeller extends StatelessWidget {
  const CoustomTopSeller({
    super.key,
    required this.image,
    required this.title,
    required this.subTitle,
  });
  final String image;
  final String title;
  final String subTitle;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 90,
          height: 80,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            image: DecorationImage(image: NetworkImage(image)),
          ),
        ),
        Gap(20),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CoustomText(
              text: title,
              color: AppColors.cW,
              size: 17,
              weight: FontWeight.w900,
            ),
            Gap(5),
            CoustomText(
              text: subTitle,
              color: AppColors.cW,
              size: 17,
              weight: FontWeight.w200,
            ),
          ],
        ),
      ],
    );
  }
}
