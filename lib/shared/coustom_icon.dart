import 'package:flutter/material.dart';

class CoustomIcon extends StatelessWidget {
  const CoustomIcon({super.key, required this.icon,required this.onPressed, required this.color, required this.size});
  final Widget icon;
  final void Function() onPressed;
  final Color color;
  final double size;
  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: onPressed, icon: icon,color:color ,iconSize: size,);
  }
}
