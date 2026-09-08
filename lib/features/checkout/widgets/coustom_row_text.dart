import 'package:dropp_app/shared/coustom_long_text.dart';
import 'package:dropp_app/shared/coustom_text.dart';
import 'package:flutter/material.dart';

class CoustomRowText extends StatelessWidget {
  const CoustomRowText({
    super.key,
    required this.text1,
    required this.text2,
    required this.color,
  });
  final String text1;
  final String text2;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CoustomLongText(
          text: text1,
          color: color,
          size: 22,
          weight: FontWeight.w500,
        ),
        CoustomLongText(
          text: text2,
          color: color,
          size: 22,
          weight: FontWeight.w500,
        ),
      ],
    );
  }
}
