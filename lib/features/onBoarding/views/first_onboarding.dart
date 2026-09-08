import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/features/onBoarding/widgets/coustom_onboarding_body.dart';
import 'package:flutter/material.dart';

class FirstOnboarding extends StatelessWidget {
  const FirstOnboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: AppColors.cB,
      body:const CoustomOnboardingBody(
        image: 'assets/OnBoarding1.png',
        text1: 'Discover Your \nNext Favorite',
        text2:
            'Explore premium clothing collections crafted for comfort and style.',
      ),
    );
  }
}
