import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/features/auth/data/auth_repo.dart';
import 'package:dropp_app/features/auth/views/login_view.dart';
import 'package:dropp_app/features/auth/views/rest_password_view.dart';
import 'package:dropp_app/features/auth/widgets/cousom_text_feild.dart';
import 'package:dropp_app/features/auth/widgets/coustom_otp_container.dart';
import 'package:dropp_app/shared/coustom_button.dart';
import 'package:dropp_app/shared/coustom_long_text.dart';
import 'package:dropp_app/shared/coustom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class OtpViewForRestPassword extends StatefulWidget {
  const OtpViewForRestPassword({super.key, required this.email});
  final String email;
  @override
  State<OtpViewForRestPassword> createState() => _OtpViewState();
}

class _OtpViewState extends State<OtpViewForRestPassword> {
  final TextEditingController _otpController1 = TextEditingController();
  final TextEditingController _otpController2 = TextEditingController();
  final TextEditingController _otpController3 = TextEditingController();
  final TextEditingController _otpController4 = TextEditingController();
  final TextEditingController _otpController5 = TextEditingController();
  final TextEditingController _otpController6 = TextEditingController();
  final TextEditingController _Resetcontroller = TextEditingController();

  bool obscureText = false;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  AuthRepo authRepo = AuthRepo();
  Future<void> verifyOtp() async {
    if (_formKey.currentState!.validate()) {
      final otp =
          _otpController1.text +
          _otpController2.text +
          _otpController3.text +
          _otpController4.text +
          _otpController5.text +
          _otpController6.text;
      final success = await authRepo.verifyOtp(widget.email, otp);
      if (success) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                RestPasswordView(email: widget.email, otp: otp),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Invalid OTP. Please try again.')),
        );
      }
    }
  }

  Future<void> restpassword() async {
    if (_formKey.currentState!.validate()) {
      final otp =
          _otpController1.text +
          _otpController2.text +
          _otpController3.text +
          _otpController4.text +
          _otpController5.text +
          _otpController6.text;
      final success = await authRepo.resetPassword(
        widget.email,
        otp,
        _Resetcontroller.text,
      );
      if (success) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LoginView()),
        );
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Password Is Short')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Scaffold(
        backgroundColor: AppColors.cB,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(100),
                CoustomText(
                  text: 'Reset Password',
                  color: AppColors.cW,
                  size: 24,
                  weight: FontWeight.w900,
                ),
                Gap(15),
                const CoustomLongText(
                  text:
                      'You need to enter 4-digit code we send to your email adress :',
                  color: Colors.grey,
                  size: 24,
                  weight: FontWeight.w500,
                ),
                const Gap(60),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CoustomOtpContainer(
                      controller: _otpController1,
                      onChanged: (p0) {
                        if (p0.length == 1) {
                          FocusScope.of(context).nextFocus();
                        }
                      },
                    ),
                    CoustomOtpContainer(
                      controller: _otpController2,
                      onChanged: (p0) {
                        if (p0.length == 1) {
                          FocusScope.of(context).nextFocus();
                        }
                      },
                    ),
                    CoustomOtpContainer(
                      controller: _otpController3,
                      onChanged: (p0) {
                        if (p0.length == 1) {
                          FocusScope.of(context).nextFocus();
                        }
                      },
                    ),
                    CoustomOtpContainer(
                      controller: _otpController4,
                      onChanged: (p0) {
                        if (p0.length == 1) {
                          FocusScope.of(context).nextFocus();
                        }
                      },
                    ),
                    CoustomOtpContainer(
                      controller: _otpController5,
                      onChanged: (p0) {
                        if (p0.length == 1) {
                          FocusScope.of(context).nextFocus();
                        }
                      },
                    ),
                    CoustomOtpContainer(
                      controller: _otpController6,
                      onChanged: (p0) {
                        if (p0.length == 1) {
                          FocusScope.of(context).nextFocus();
                        }
                      },
                    ),
                  ],
                ),
                const Gap(50),
                const CoustomLongText(
                  text: 'New Password :',
                  color: Colors.grey,
                  size: 24,
                  weight: FontWeight.w500,
                ),
                const Gap(30),
                CousomTextFeild(
                  controller: _Resetcontroller,
                  text: 'New Password',
                  obscureText: obscureText,
                ),
                const Gap(100),
                CoustomButton(title: 'Save', onTap: restpassword),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
