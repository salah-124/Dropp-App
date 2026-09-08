import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CoustomIconLogin extends StatelessWidget {
  const CoustomIconLogin({
    super.key,
    required this.logo,
    required this.onTap,
    this.color,
  });
  final String logo;
  final void Function() onTap;
  final Color? color;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

      child: SvgPicture.asset(logo, height: 40, color: color),
    );
  }
}
