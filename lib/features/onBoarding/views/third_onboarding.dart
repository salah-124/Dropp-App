import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/features/onBoarding/widgets/coustom_onboarding_body.dart';
import 'package:flutter/material.dart';

class ThirdOnboarding extends StatelessWidget {
  const ThirdOnboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cB,
      body:const CoustomOnboardingBody(
        image: 'assets/OnBoarding3.png',
        text1: 'Fast. Reliable. \n At Your Door.',
        text2: 'We deliver your order quickly \n and securely, every time.',
      ),
    );
  }
}
