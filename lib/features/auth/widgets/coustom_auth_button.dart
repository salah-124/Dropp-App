import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:flutter/cupertino.dart';

class CoustomAuthButton extends StatelessWidget {
  const CoustomAuthButton({
    super.key,
    required this.text,
    required this.onTap,
      required this.color,
    required this.textColor,
  });
  final String text;
  final void Function() onTap;

  final Color color;
 
  final Color textColor;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
    onTap:onTap ,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 150),
        width: 180,
        height: 55,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [BoxShadow(blurRadius: 3, color: AppColors.cW)],
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color:textColor ,
              fontWeight: FontWeight.w900,
              fontSize: 30,
            ),
          ),
        ),
      ),
    );
  }
}
