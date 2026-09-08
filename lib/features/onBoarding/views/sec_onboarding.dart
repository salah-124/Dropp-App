import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/features/onBoarding/widgets/coustom_onboarding_body.dart';
import 'package:flutter/material.dart';

class SecOnboarding extends StatelessWidget {
  const SecOnboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cB,
      body:const CoustomOnboardingBody(
        image: 'assets/OnBoarding2.png',
        text1: 'Shop with \n Ease',
        text2: 'Find, filter, and shop your style \n in just a few taps.',
      ),
    );
  }
}
