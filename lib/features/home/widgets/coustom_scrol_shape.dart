import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:flutter/material.dart';

class CoustomScrolShape extends StatelessWidget {
  const CoustomScrolShape({super.key, required this.isActive});
  final bool isActive;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 18,
      height: 3,
      color: isActive ? AppColors.cW : Colors.grey,
    );
  }
}
