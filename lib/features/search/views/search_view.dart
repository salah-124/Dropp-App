import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/shared/coustom_search.dart';
import 'package:dropp_app/shared/coustom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  final TextEditingController _SearchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Scaffold(
        backgroundColor: AppColors.cB,
        body: Column(
          children: [
            Gap(60),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: CoustomSearch(controller: _SearchController)),
                Gap(5),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: CoustomText(
                    text: 'Cansel',
                    color: AppColors.cW,
                    size: 22,
                    weight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
