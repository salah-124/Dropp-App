import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class CoustomForgetPassword extends StatelessWidget {
  const CoustomForgetPassword({super.key, required this.onTap});
final void Function() onTap;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Forget Your Password ?',
          style: TextStyle(color: Colors.grey, fontSize: 18),
        ),
        Gap(4),
        GestureDetector(
          onTap:onTap ,
          child: Text(
            'Rest Password',
            style: TextStyle(color: AppColors.cW, fontSize: 18),
          ),
        ),
      ],
    );
  }
}
