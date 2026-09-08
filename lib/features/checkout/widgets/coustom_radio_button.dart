import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/shared/coustom_long_text.dart';
import 'package:dropp_app/shared/coustom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class CoustomRadioButton extends StatelessWidget {
  const CoustomRadioButton({
    super.key,
    required this.methodDelivery,
    required this.amountDelivery,
    required this.desc,
    required this.radiovalue,
    required this.groupValue,
    required this.onRadioChanged,
  });
  final String methodDelivery;
  final String amountDelivery;
  final String desc;
  final String radiovalue;
  final String groupValue;
  final void Function(String?) onRadioChanged;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CoustomText(
                text: methodDelivery,
                color: AppColors.cW,
                size: 18,
                weight: FontWeight.w900,
              ),
              CoustomLongText(
                text: amountDelivery,
                color: AppColors.cW,
                size: 18,
                weight: FontWeight.w900,
              ),
            ],
          ),
          Gap(10),
          CoustomLongText(
            text: desc,
            color: Colors.grey,
            size: 18,
            weight: FontWeight.w400,
          ),
        ],
      ),
      leading: Radio<String>(
        activeColor: AppColors.cW,
        value: radiovalue,
        groupValue: groupValue,
        onChanged: onRadioChanged,
      ),
    );
  }
}
