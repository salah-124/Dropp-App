import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/features/auth/data/auth_repo.dart';
import 'package:dropp_app/features/auth/views/otp_view_for_rest_password.dart';
import 'package:dropp_app/features/auth/widgets/cousom_text_feild.dart';
import 'package:dropp_app/features/auth/widgets/coustom_auth_button.dart';
import 'package:dropp_app/shared/coustom_long_text.dart';
import 'package:dropp_app/shared/coustom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class ForgetPasswordView extends StatefulWidget {
  const ForgetPasswordView({super.key});

  @override
  State<ForgetPasswordView> createState() => _ForgetPasswordViewState();
}

class _ForgetPasswordViewState extends State<ForgetPasswordView> {
  bool obscureText = false;
  final TextEditingController _emailController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  AuthRepo authRepo = AuthRepo();
  Future<void> forgetPassword() async {
    try {
      if (_formKey.currentState!.validate()) {
        final success = await authRepo.forgetPassword(
          _emailController.text.trim(),
        );

        if (success) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  OtpViewForRestPassword(email: _emailController.text.trim()),
            ),
          );
          if (!mounted) return;

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Email sent successfully')),
          );
        } else {
          if (!mounted) return;

          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Failed to send email')));
        }
      }
    } catch (e) {
      print('Error during forget password: $e');
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('An error occurred')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Scaffold(
        backgroundColor: AppColors.cB,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(70),
              CoustomText(
                text: 'Forgot Password',
                color: AppColors.cW,
                size: 24,
                weight: FontWeight.w900,
              ),
              const Gap(60),
              const CoustomLongText(
                text:
                    'We need your email adress so we can send you the password reset code.',
                color: Colors.grey,
                size: 24,
                weight: FontWeight.w500,
              ),
              const Gap(30),
              CousomTextFeild(
                text: 'Email Address',
                obscureText: obscureText,
                controller: _emailController,
              ),
              const Gap(30),
              Center(
                child: CoustomAuthButton(
                  onTap: () {
                    forgetPassword();
                  },
                  text: 'Send',
                  color: AppColors.cW,
                  textColor: AppColors.cB,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
