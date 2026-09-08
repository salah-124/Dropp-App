import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/features/auth/widgets/coustom_profile_appbar.dart';
import 'package:dropp_app/shared/coustom_long_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class TermsconditionsView extends StatelessWidget {
  const TermsconditionsView({super.key});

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
              CoustomProfileAppbar(text: 'Terms & conditions'),
              const Gap(30),
              CoustomLongText(
                text: '''
Terms & Conditions

Last Updated: September 8, 2026

1. Acceptance of Terms
By using Dropp, you agree to comply with and be bound by these Terms & Conditions. If you do not agree with these terms, please do not use the application.

2. Use of the App
You agree to use Dropp only for lawful purposes and in a way that does not harm the application or other users.

3. User Accounts
You are responsible for keeping your account information accurate and secure. You are also responsible for all activity performed through your account.

4. Products and Orders
Product information, prices, availability, and descriptions may change at any time without prior notice. We reserve the right to refuse or cancel an order when necessary.

5. Payments
All payments must be made through the available payment methods provided by Dropp. You agree to provide accurate payment information when placing an order.

6. Returns and Refunds
Returns, exchanges, and refunds are subject to the applicable return and refund policies provided by Dropp.

7. Intellectual Property
All content available through Dropp, including logos, designs, images, text, and other materials, belongs to Dropp or its respective owners and may not be used without permission.

8. Privacy
Your use of Dropp is also subject to our Privacy Policy, which explains how your information is collected and used.

9. Changes to These Terms
We may update these Terms & Conditions from time to time. Continued use of Dropp after changes are made means that you accept the updated terms.

10. Contact Us
If you have any questions about these Terms & Conditions, please contact us through the contact information provided in the application.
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
