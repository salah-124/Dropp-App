import 'package:flutter/material.dart';

class CoustomText extends StatelessWidget {
  const CoustomText({
    super.key,
    required this.text,
    required this.color,
    required this.size,
    required this.weight,
  });
  final String text;
  final Color color;
  final double size;
  final FontWeight weight;
  @override
  Widget build(BuildContext context) {
    return Text(
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      text.split(' ').take(2).join(' '),

      style: TextStyle(color: color, fontSize: size, fontWeight: weight),
    );
  }
}
