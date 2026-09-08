import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/features/checkout/views/address_view.dart';
import 'package:dropp_app/features/checkout/widgets/coustom_delivery_detailes.dart';
import 'package:dropp_app/features/checkout/widgets/coustom_order_summary.dart';
import 'package:dropp_app/features/checkout/widgets/coustom_reviewpay_app_bar.dart';
import 'package:dropp_app/features/checkout/widgets/coustom_row_text.dart';
import 'package:dropp_app/root.dart';
import 'package:dropp_app/shared/coustom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class ReviewpayView extends StatefulWidget {
  const ReviewpayView({super.key});

  @override
  State<ReviewpayView> createState() => _ReviewpayViewState();
}

class _ReviewpayViewState extends State<ReviewpayView> {
  int amount = 1;
  int price = 39;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Scaffold(
        backgroundColor: AppColors.cB,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(60),
            CoustomReviewpayAppBar(onPressed: () => Navigator.pop(context)),
            Gap(30),
            CoustomDeliveryDetailes(
              name: 'Salah Ayman',
              email: 'Jackdoe@icloud.com',
              address: '123 Elm Street, Los Angeles, CA 90001',
              deliverMethod: 'Standard Delivery (4-6 business days)',
            ),
            Gap(20),
            CoustomOrderSummary(
              image:
                  'https://images.metmuseum.org/CRDImages/es/web-large/DP-14793-008.jpg',
              title: 'Street Flow Tee',
              subTitle: 'subTitle',
              price: '\$$price',
              amount: amount,
              onadd: () {
                setState(() {
                  amount++;
                });
              },
              onMinus: () {
                if (amount > 1) {
                  setState(() {
                    amount--;
                  });
                }
              },
            ),
            CoustomRowText(
              text1: 'Subtotal',
              text2: '\$$price',
              color: Colors.grey,
            ),
            CoustomRowText(
              text1: 'Shipping',
              text2: 'Standard - Free',
              color: Colors.grey,
            ),
            CoustomRowText(
              text1: 'Total',
              text2: '\$${price * amount}',
              color: AppColors.cW,
            ),
            Gap(10),
            CoustomButton(
              title: 'Continuo',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AddressView()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
