import 'package:flutter/cupertino.dart';

class CoustomAbimatedButton extends StatelessWidget {
  const CoustomAbimatedButton({
    super.key,
    required this.text,
    required this.color,
    required this.textColor,
  });
  final String text;
  final Color color;
  final Color textColor;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: TextStyle(
              color: textColor,
              fontSize: 26,
              fontWeight: FontWeight.w700,
            ),
          ),
          Icon(
            CupertinoIcons.right_chevron,
            size: 30,
            fontWeight: FontWeight.w700,
          ),
        ],
      ),
    );
  }
}
