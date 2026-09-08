import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/core/network/api_error.dart';
import 'package:dropp_app/features/checkout/data/address_repo.dart';
import 'package:dropp_app/features/checkout/views/checkout_view.dart';
import 'package:dropp_app/features/checkout/widgets/coustochecout_text_feild.dart';
import 'package:dropp_app/shared/coustom_button.dart';
import 'package:dropp_app/shared/coustom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class AddressView extends StatefulWidget {
  const AddressView({super.key});

  @override
  State<AddressView> createState() => _AddressViewState();
}

class _AddressViewState extends State<AddressView> {
  final TextEditingController _streetController = TextEditingController();
  final TextEditingController _CityController = TextEditingController();
  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  final TextEditingController _StateController = TextEditingController();
  final TextEditingController _apartmentController = TextEditingController();

  final AddressRepo addressRepo = AddressRepo();
  Future<void> addAddress() async {
    try {
      final response = await addressRepo.addAddress(
        state: _StateController.text,
        city: _CityController.text,
        street: _streetController.text,
        apartment: _apartmentController.text,
        phoneNumber: _phoneNumberController.text,
        notes: _notesController.text,
      );
      print('response is : $response');
      if (response != null) {
        if (!mounted) return;
        final addressId = response['id'];
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Addres Added Successfully')),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => CheckoutView(addressId: addressId,address: _streetController.text,),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      String errorMessage = 'Error In Add Address';

      if (e is ApiError) {
        errorMessage = e.message;
      }

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(errorMessage)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cB,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Gap(70),
          CoustomText(
            text: 'Delivery Address',
            color: AppColors.cW,
            size: 24,
            weight: FontWeight.w900,
          ),
          Gap(100),
          CoustochecoutTextFeild(
            controller: _StateController,
            hintText: 'Your State',
          ),
          Gap(25),
          CoustochecoutTextFeild(
            controller: _CityController,
            hintText: 'Your City',
          ),
          Gap(25),
          CoustochecoutTextFeild(
            controller: _streetController,
            hintText: 'Your Street',
          ),
          Gap(25),

          CoustochecoutTextFeild(
            controller: _phoneNumberController,
            hintText: 'Your phoneNumber',
          ),
          Gap(25),
          CoustochecoutTextFeild(
            controller: _notesController,
            hintText: 'Note',
          ),
          Gap(25),
          CoustochecoutTextFeild(
            controller: _apartmentController,
            hintText: 'Your Apartment',
          ),

          Gap(190),
          CoustomButton(title: 'Continue', onTap: addAddress),
        ],
      ),
    );
  }
}
