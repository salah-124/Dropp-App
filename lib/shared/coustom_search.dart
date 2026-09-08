import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CoustomSearch extends StatelessWidget {
  const CoustomSearch({super.key, required this.controller, this.onChanged, this.onTap});
  final TextEditingController controller;
  final void Function(String)? onChanged;
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged:onChanged ,
      style: TextStyle(color: AppColors.cB),
      decoration: InputDecoration(
        fillColor: AppColors.cW,
        filled: true,
        hintText: 'Search for hoodies...',
        hintStyle: TextStyle(color: Colors.grey),
        prefixIcon: Icon(CupertinoIcons.search),
        suffixIcon: IconButton(onPressed: onTap, icon: Icon(CupertinoIcons.xmark, color: Colors.grey)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
