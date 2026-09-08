import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/features/Favorites/widgets/coustom_favourite_app_bar.dart';
import 'package:dropp_app/shared/item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class Favourite extends StatefulWidget {
  const Favourite({super.key});

  @override
  State<Favourite> createState() => _FavouriteState();
}

List<String> images = [
  'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c0/Model_wearing_hammered_gold-plated_jewelry_with_white_blouse.jpg/960px-Model_wearing_hammered_gold-plated_jewelry_with_white_blouse.jpg',
  'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6f/Sub-Mycenaean_jewelry%2C_1025-900_BC%2C_AM_of_Nafplio%2C_202241x.jpg/960px-Sub-Mycenaean_jewelry%2C_1025-900_BC%2C_AM_of_Nafplio%2C_202241x.jpg',
  "https://cdn.phototourl.com/free/2026-09-06-dc705722-640d-4465-a9af-a00051e354f4.png",
];
List<String> title = ['New product', 'New product', 'New product'];
List<String> subTitle = [
  "Add New Product",
  "Add New Product",
  "Add New Product",
];
List<int> price = [39, 60, 9938];

class _FavouriteState extends State<Favourite> {
  bool isPressed = false;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Scaffold(
        backgroundColor: AppColors.cB,
        body: Column(
          children: [
            const Gap(60),
            CoustomFavouriteAppBar(
              clearButton: () {
                setState(() {
                  isPressed = true;
                });
              },
            ),
            Expanded(
              child: GridView.builder(
                itemCount: isPressed ? 0 : images.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  childAspectRatio: .7,
                  crossAxisCount: 2,
                ),
                itemBuilder: (context, index) {
                  return Item(
                    image: images[index],
                    title: title[index],
                    subTitle: subTitle[index],
                    price: '\$${price[index]}',
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
