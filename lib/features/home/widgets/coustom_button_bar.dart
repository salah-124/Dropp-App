import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CoustomButtonBar extends StatelessWidget {
  const CoustomButtonBar({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 30),
      child: Container(
        padding: EdgeInsets.only(right: 20, left: 20, bottom: 8),
        width: double.infinity,
        height: 85,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: .12),
          borderRadius: BorderRadius.circular(35),
          border: Border.all(
            color: Colors.white.withValues(alpha: .2),
            width: 1,
          ),
        ),
        child: child,
      ),
    );
  }
}
