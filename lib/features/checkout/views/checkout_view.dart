import 'package:dio/dio.dart';
import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/features/checkout/views/review_pay_view.dart';
import 'package:dropp_app/features/checkout/widgets/coustochecout_text_feild.dart';
import 'package:dropp_app/features/checkout/widgets/coustom_checkout_app_bar.dart';
import 'package:dropp_app/features/checkout/widgets/coustom_radio_button.dart';
import 'package:dropp_app/features/shop/data/shop_model.dart';
import 'package:dropp_app/features/shop/data/shop_repo.dart';
import 'package:dropp_app/shared/coustom_button.dart';
import 'package:dropp_app/shared/coustom_long_text.dart';
import 'package:dropp_app/shared/coustom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class CheckoutView extends StatefulWidget {
  const CheckoutView({
    super.key,
    required this.addressId,
    required this.address,
  });
  final String addressId;
  final String address;
  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  final TextEditingController _AddressController = TextEditingController();
  List<String> options = ['Standard Delivery', 'Express Delivery'];
  String currentOption = 'Standard Delivery';
  String CashOnDelivery = 'string';
  final ShopRepo shopRepo = ShopRepo();
  Future<void> checkOut() async {
    try {
      final response = await shopRepo.checkOut(
        widget.addressId,
        CashOnDelivery,
      );
      print('response is : $response.');
      if (response != null) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ReviewpayView()),
        );
      }
    } catch (e) {
      print('Get Cart Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Scaffold(
        backgroundColor: AppColors.cB,
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(60),
              CoustomCheckoutAppBar(onPressed: () => Navigator.pop(context)),
              Gap(30),
              CoustomText(
                text: 'Delivery',
                color: AppColors.cW,
                size: 28,
                weight: FontWeight.w900,
              ),
              Gap(30),

              CoustomLongText(
                text: widget.address,
                color: AppColors.cW,
                size: 20,
                weight: FontWeight.w900,
              ),
              Gap(40),
              CoustomText(
                text: 'Delivery Method',
                color: AppColors.cW,
                size: 28,
                weight: FontWeight.w900,
              ),
              Gap(60),
              CoustomRadioButton(
                methodDelivery: 'Standard Delivery',
                amountDelivery: 'Free',
                desc:
                    'Arrives in 4–6 business days. We ship through trusted carriers with tracking included',
                radiovalue: options[0],
                groupValue: currentOption,
                onRadioChanged: (p0) {
                  setState(() {
                    currentOption = p0.toString();
                  });
                },
              ),
              Gap(60),
              CoustomRadioButton(
                methodDelivery: 'Express Delivery',
                amountDelivery: '\$5.99',
                desc:
                    'Delivery arrives in 1–2 business days. Orders placed before 2PM are shipped the same day',
                radiovalue: options[1],
                groupValue: currentOption,
                onRadioChanged: (p0) {
                  setState(() {
                    currentOption = p0.toString();
                  });
                },
              ),
              Gap(100),
              CoustomButton(title: 'Confirm', onTap: checkOut),
            ],
          ),
        ),
      ),
    );
  }
}
