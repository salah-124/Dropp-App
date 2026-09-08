import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/features/home/widgets/coustom_home_appbar.dart';
import 'package:dropp_app/features/home/widgets/coustom_scrol_shape.dart';
import 'package:dropp_app/features/item_detailes_view.dart/views/item_detials_view.dart';
import 'package:dropp_app/features/shop/data/shop_model.dart';
import 'package:dropp_app/features/shop/data/shop_repo.dart';
import 'package:dropp_app/features/shop/views/shop_view.dart';
import 'package:dropp_app/shared/coustom_search.dart';
import 'package:dropp_app/features/home/widgets/coustom_top_seller.dart';
import 'package:dropp_app/shared/coustom_text.dart';
import 'package:dropp_app/shared/item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final TextEditingController _SearchController = TextEditingController();
  final PageController? _pageController = PageController();
  int index = 0;
  bool isLoading = true;
  List<ShopModel> products = [];
  List filterProducts = [];
  final ShopRepo shopRepo = ShopRepo();
  Future<void> getProducts() async {
    try {
      setState(() {
        isLoading = true;
      });
      final data = await shopRepo.getProducts();
      print('DATA: $data');
      print('DATA LENGTH: ${data.length}');
      setState(() {
        products = data;
        filterProducts = data;
        isLoading = false;
      });
      print('PRODUCTS LENGTH: ${products.length}');
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      print(e);
    }
  }

  @override
  void initState() {
    getProducts();
    filterProducts = products;
    super.initState();
  }

  void _searchFunction(String keyWord) {
    setState(() {
      filterProducts = products.where((products) {
        final title = products.name.toString().toLowerCase();
        final input = keyWord.toLowerCase();
        return title.startsWith(input);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Skeletonizer(
        enabled: isLoading,
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: Scaffold(
            backgroundColor: AppColors.cB,
            body: Column(
              children: [
                const Gap(60),
                CoustomHomeAppbar(
                  onPressed: () {},
                  text: 'Good Morning, Salah',
                ),
                const Gap(35),
                CoustomSearch(
                  controller: _SearchController,
                  onChanged: _searchFunction,
                  onTap: () {
                    setState(() {
                      _SearchController.text = '';
                      _searchFunction('');
                    });
                  },
                ),
                const Gap(45),
                SizedBox(
                  height: 90,
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: (value) {
                      setState(() {
                        index = value;
                      });
                    },
                    itemCount: 3,
                    itemBuilder: (context, index) {
                      final product = products[index];
                      return CoustomTopSeller(
                        image: product.image,
                        title: product.name,
                        subTitle: product.desc,
                      );
                    },
                  ),
                ),
                const Gap(10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CoustomScrolShape(isActive: index == 0),
                    const Gap(5),
                    CoustomScrolShape(isActive: index == 1),
                    const Gap(5),
                    CoustomScrolShape(isActive: index == 2),
                    const Gap(5),
                  ],
                ),
                const Gap(60),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CoustomText(
                          text: 'Added Now',
                          color: AppColors.cW,
                          size: 24,
                          weight: FontWeight.w900,
                        ),
                        GestureDetector(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => ShopView()),
                          ),

                          child: const CoustomText(
                            text: 'See All',
                            color: Colors.grey,
                            size: 18,
                            weight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                    const CoustomText(
                      text: 'Recommended For You',
                      color: Colors.grey,
                      size: 18,
                      weight: FontWeight.w900,
                    ),
                  ],
                ),
                const Gap(40),
                SizedBox(
                  height: 280,
                  child: ListView.builder(
                    itemCount: filterProducts.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      final product = filterProducts[index];
                      return GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ItemDetialsView(productId: product.id),
                          ),
                        ),
                        child: Item(
                          image: product.image,
                          title: product.name,
                          subTitle: product.desc,
                          price: product.price.toString(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
