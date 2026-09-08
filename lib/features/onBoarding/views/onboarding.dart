import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/features/auth/views/login_view.dart';
import 'package:dropp_app/features/onBoarding/views/first_onboarding.dart';
import 'package:dropp_app/features/onBoarding/views/sec_onboarding.dart';
import 'package:dropp_app/features/onBoarding/views/third_onboarding.dart';
import 'package:dropp_app/features/onBoarding/widgets/animated_circle.dart';
import 'package:dropp_app/features/onBoarding/widgets/coustom_animated_button.dart';
import 'package:dropp_app/features/onBoarding/widgets/coustom_skip_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  bool isPressed = false;
  PageController controller = PageController();
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cB,
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: PageView(
                  onPageChanged: (value) {
                    setState(() {
                      index = value;
                    });
                  },
                  controller: controller,
                  children: [
                    FirstOnboarding(),
                    SecOnboarding(),
                    ThirdOnboarding(),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AnimatedCircle(isActive: index == 0),
                  const Gap(5),
                  AnimatedCircle(isActive: index == 1),
                  const Gap(5),
                  AnimatedCircle(isActive: index == 2),
                  const Gap(5),
                ],
              ),
              const Gap(30),
              GestureDetector(
                onTapDown: (details) {
                  setState(() {
                    isPressed = true;
                  });
                  if (index < 2) {
                    controller.animateToPage(
                      index + 1,
                      duration: Duration(milliseconds: 300),
                      curve: Curves.linear,
                    );
                  } else {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) =>const LoginView()),
                    );
                  }
                },
                onTapUp: (details) {
                  setState(() {
                    isPressed = false;
                  });
                },
                child: AnimatedContainer(
                  duration:const Duration(seconds: 1),
                  width: 400,
                  height: 60,
                  decoration: BoxDecoration(
                    color: isPressed ? AppColors.cB : AppColors.cW,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: CoustomAbimatedButton(
                    text: index == 2 ? 'LogIn' : 'Next',
                    color: AppColors.cB,
                    textColor: AppColors.cB,
                  ),
                ),
              ),
            const  Gap(40),
            ],
          ),
          Positioned(
            right: 5,
            top: 40,
            child: CoustomSkipButton(
              onTap: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) =>const LoginView()),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
