import 'package:flutter/material.dart';

class AnimatedCircle extends StatelessWidget {
  const AnimatedCircle({super.key, required this.isActive});
  final bool isActive;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      width: 40,
      height: isActive ? 20 : 15,
      decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white),
    );
  }
}
