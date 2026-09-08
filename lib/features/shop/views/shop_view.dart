import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/features/item_detailes_view.dart/views/item_detials_view.dart';
import 'package:dropp_app/features/shop/data/shop_model.dart';
import 'package:dropp_app/features/shop/data/shop_repo.dart';
import 'package:dropp_app/features/shop/widget/coustom_shop_app_bar.dart';
import 'package:dropp_app/root.dart';
import 'package:dropp_app/shared/coustom_search.dart';
import 'package:dropp_app/shared/item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ShopView extends StatefulWidget {
  const ShopView({super.key});

  @override
  State<ShopView> createState() => _ShopViewState();
}

class _ShopViewState extends State<ShopView> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _SearchController = TextEditingController();

  int selectedCategory = 0;
  bool isLoading = true;
  final int pageSize = 10;
  int currentPage = 1;
  bool hasNextPage = true;
  bool isLoadingMoreItem = false;
  List<ShopModel> products = [];
  List filterProducts = [];
  final ShopRepo shopRepo = ShopRepo();
  Future<void> getProducts() async {
    try {
      if (isLoadingMoreItem || !hasNextPage) return;

      if (currentPage == 1) {
        setState(() {
          isLoading = true;
        });
      } else {
        setState(() {
          isLoadingMoreItem = true;
        });
      }

      final data = await shopRepo.getProducts(
        page: currentPage,
        pageSize: pageSize,
      );

      setState(() {
        products.addAll(data);

        if (data.length < pageSize) {
          hasNextPage = false;
        } else {
          currentPage++;
        }

        isLoading = false;
        isLoadingMoreItem = false;
      });

      print('PRODUCTS LENGTH: ${products.length}');
      print('CURRENT PAGE: $currentPage');
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
        isLoadingMoreItem = false;
      });

      print(e);
    }
  }

  @override
  void initState() {
    filterProducts = products;

    super.initState();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent - 200 &&
          !isLoadingMoreItem &&
          hasNextPage) {
        getProducts();
      }
    });

    getProducts();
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
  void dispose() {
    _scrollController.dispose();
    super.dispose();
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
                CoustomShopAppBar(),
                const Gap(20),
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
                const Gap(10),
                Expanded(
                  child: GridView.builder(
                    itemCount: filterProducts.length,
                    controller: _scrollController,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 30,
                      mainAxisSpacing: 10,
                      childAspectRatio: .7,
                    ),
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
