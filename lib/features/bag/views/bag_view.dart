import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/features/bag/data/cart_model.dart';
import 'package:dropp_app/features/bag/widgets/coustom_bag_app_bar.dart';
import 'package:dropp_app/features/bag/widgets/coustom_bag_item.dart';
import 'package:dropp_app/features/bag/data/cart_repo.dart';
import 'package:dropp_app/features/checkout/views/review_pay_view.dart';
import 'package:dropp_app/shared/coustom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:skeletonizer/skeletonizer.dart';

class BagView extends StatefulWidget {
  const BagView({super.key});

  @override
  State<BagView> createState() => _BagViewState();
}

class _BagViewState extends State<BagView> {
  int intemCount = 11;
  int amount = 1;
  bool isLoading = false;
  final CartRepo cartRepo = CartRepo();
  List<CartModel> cartItems = [];

  Future<void> getCart() async {
    try {
      setState(() {
        isLoading = true;
      });
      final response = await cartRepo.getCart();

      print('Bag Cart: $response');

      setState(() {
        isLoading = false;
        cartItems = (response['cartItems'] as List)
            .map((item) => CartModel.fromJson(item))
            .toList();
      });
    } catch (e) {
      print('Get Cart Error: $e');
    }
  }

  @override
  void initState() {
    super.initState();
    getCart();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Skeletonizer(
        enabled: isLoading,
        child: Scaffold(
          backgroundColor: AppColors.cB,
          body: Column(
            children: [
              const Gap(60),
              CoustomBagAppBar(itemCount: cartItems.length),
              Expanded(
                child: ListView.builder(
                  scrollDirection: Axis.vertical,
                  itemCount: cartItems.length,
                  itemBuilder: (context, index) {
                    final item = cartItems[index];
                    int amount = item.quantity;
                    return CoustomBagItem(
                      image: item.image,
                      title: item.name,
                      subTitle: item.name,
                      amount: item.quantity,
                      price: item.totalPrice.toString(),
                      onadd: () {
                        setState(() {
                          item.quantity++;
                        });
                        print(
                          'Product Name ${item.name} & amount is ${item.quantity}',
                        );
                      },

                      onminus: () {
                        if (item.quantity > 1) {
                          setState(() {
                            item.quantity--;
                          });
                          print(
                            'Product Name ${item.name} & amount is ${item.quantity}',
                          );
                        }
                      },
                    );
                  },
                ),
              ),
              const Gap(15),
              CoustomButton(
                title: 'Checkout',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ReviewpayView(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
