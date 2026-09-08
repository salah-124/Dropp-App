import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CoustomItemImage extends StatelessWidget {
  const CoustomItemImage({
    super.key,
    required this.image,
    required this.favouriteButton,
  });
  final String image;
  final void Function() favouriteButton;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          margin: EdgeInsets.only(right: 10),
          width: 400,
          height: 400,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Color(0xffF6F6F6),
            image: DecorationImage(
              image: NetworkImage(image),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          right: 10,
          child: IconButton(
            onPressed: favouriteButton,
            icon: Icon(
              CupertinoIcons.heart,
              color: AppColors.cB,
              size: 30,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
