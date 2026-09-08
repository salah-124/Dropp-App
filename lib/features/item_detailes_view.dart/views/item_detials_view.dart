import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/features/bag/data/cart_repo.dart';
import 'package:dropp_app/features/item_detailes_view.dart/widgets/coustom_item_app_bar.dart';
import 'package:dropp_app/features/item_detailes_view.dart/widgets/coustom_item_detailes.dart';
import 'package:dropp_app/features/item_detailes_view.dart/widgets/coustom_item_image.dart';
import 'package:dropp_app/features/shop/data/shop_model.dart';
import 'package:dropp_app/features/shop/data/shop_repo.dart';
import 'package:dropp_app/shared/coustom_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ItemDetialsView extends StatefulWidget {
  const ItemDetialsView({super.key, required this.productId});
  final String productId;

  @override
  State<ItemDetialsView> createState() => _ItemDetialsViewState();
}

class _ItemDetialsViewState extends State<ItemDetialsView> {
  List<String> favoriteIds = [];
  bool islOADING = false;
  final ShopRepo shopRepo = ShopRepo();
  ShopModel? product;
  Future<void> getProduct() async {
    setState(() {
      islOADING = true;
    });
    final data = await shopRepo.getProductById(widget.productId);

    setState(() {
      product = data;
      islOADING = false;
    });
  }

  final CartRepo cartRepo = CartRepo();
  Future<void> addToBag() async {
    try {
      final response = await cartRepo.addToCart(widget.productId, 1);

      print('Success: $response');

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Product added to cart')));
    } catch (e) {
      print('Add To Cart Error: $e');

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  void addToFavourite() {
    setState(() {
      if (favoriteIds.contains(widget.productId)) {
        favoriteIds.remove(widget.productId);
        print('Removed from favourites');
      } else {
        favoriteIds.add(widget.productId);
        print('Added to favourites: ${widget.productId}');
      }
    });
  }

  @override
  void initState() {
    getProduct();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: islOADING
          ? Scaffold(
              backgroundColor: AppColors.cB,
              body: Center(
                child: CupertinoActivityIndicator(color: AppColors.cW),
              ),
            )
          : Scaffold(
              backgroundColor: AppColors.cB,
              body: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Gap(60),
                  CoustomItemAppBar(
                    searchButton: () {},
                    itemName: product!.name,
                  ),
                  const Gap(20),
                  CoustomItemImage(
                    image: product!.image,
                    favouriteButton: addToFavourite,
                  ),
                  const Gap(20),

                  CoustomItemDetailes(
                    itemTitle: product!.name,
                    itemSubTitle: product!.desc,
                    rating: product!.rating.toString(),
                    price: product!.price.toString(),
                    desc: product!.desc,
                  ),
                  const Gap(80),
                  CoustomButton(
                    title: 'Add to Bag',
                    onTap: () {
                      print('BUTTON CLICKED');
                      addToBag();
                    },
                  ),
                ],
              ),
            ),
    );
  }
}
