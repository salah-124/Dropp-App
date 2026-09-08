import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/shared/coustom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class CoustomBagItem extends StatelessWidget {
  const CoustomBagItem({
    super.key,
    required this.image,
    required this.title,
    required this.subTitle,
    required this.amount,
    required this.price,
    required this.onadd,
    required this.onminus,
  });
  final String image;
  final String title;
  final String subTitle;
  final String price;
  final int amount;
  final void Function() onadd;
  final void Function() onminus;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25.0),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  color: AppColors.cW,
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(image: NetworkImage(image)),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CoustomText(
                        text: title,
                        color: AppColors.cW,
                        size: 12,
                        weight: FontWeight.w900,
                      ),
                      CoustomText(
                        text: subTitle,
                        color: Colors.grey,
                        size: 18,
                        weight: FontWeight.w700,
                      ),
                      CoustomText(
                        text: price,
                        color: AppColors.cW,
                        size: 18,
                        weight: FontWeight.w900,
                      ),
                      Gap(70),
                      Padding(
                        padding: const EdgeInsets.only(left: 60),
                        child: Container(
                          width: 130,
                          height: 50,
                          decoration: BoxDecoration(
                            color: AppColors.cW,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              IconButton(
                                onPressed: onminus,
                                icon: Icon(
                                  CupertinoIcons.minus,
                                  color: Colors.grey,
                                ),
                              ),
                              CoustomText(
                                text: amount.toString(),
                                color: AppColors.cB,
                                size: 20,
                                weight: FontWeight.w800,
                              ),
                              IconButton(
                                onPressed: onadd,
                                icon: Icon(
                                  CupertinoIcons.add,
                                  color: AppColors.cB,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Gap(15),
          Divider(endIndent: 50, indent: 50),
        ],
      ),
    );
  }
}
