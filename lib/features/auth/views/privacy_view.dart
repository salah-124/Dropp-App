import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/features/auth/widgets/coustom_profile_appbar.dart';
import 'package:dropp_app/shared/coustom_long_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class PrivacyView extends StatelessWidget {
  const PrivacyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cB,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(60),
              CoustomProfileAppbar(text: 'Privacy', width: 110),
              const Gap(30),
              CoustomLongText(
                text: '''
Privacy Policy

Last Updated: September 8, 2026

1. Introduction
Welcome to Dropp. Your privacy is important to us. This Privacy Policy explains how we collect, use, and protect your information when you use the Dropp application.

2. Information We Collect
When you use Dropp, we may collect information such as:
• Your name
• Email address
• Account information
• Product and order information
• Information you provide when using the application

3. How We Use Your Information
We use your information to:
• Create and manage your account
• Provide and improve our services
• Process your orders
• Personalize your experience
• Communicate with you about your account and services

4. Data Security
We take reasonable measures to protect your personal information from unauthorized access, alteration, disclosure, or destruction.

5. Data Sharing
We do not sell your personal information. We may share necessary information with trusted service providers only when required to provide our services.

6. Your Rights
You may request to access, update, or delete your personal information by contacting us.

7. Children's Privacy
Dropp is not intended for children under the age of 13, and we do not knowingly collect personal information from children.

8. Changes to This Privacy Policy
We may update this Privacy Policy from time to time. Any changes will be reflected on this page.

9. Contact Us
If you have any questions about this Privacy Policy, please contact us through the contact information provided in the application.
''',
                color: AppColors.cW,
                size: 18,
                weight: FontWeight.w400,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
