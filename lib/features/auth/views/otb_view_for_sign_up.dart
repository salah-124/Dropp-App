import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/features/auth/cubit/auth_cubit.dart';
import 'package:dropp_app/features/auth/views/login_view.dart';
import 'package:dropp_app/features/auth/widgets/coustom_otp_container.dart';
import 'package:dropp_app/shared/coustom_button.dart';
import 'package:dropp_app/shared/coustom_long_text.dart';
import 'package:dropp_app/shared/coustom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';

class OtbViewForSignUp extends StatelessWidget {
  const OtbViewForSignUp({super.key, required this.email});

  final String email;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: BlocListener<AuthCubit, AuthCubitState>(
        listener: (context, state) {
          if (state is AuthCubitSuccess) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => LoginView()),
            );
          }
          if (state is AuthCubitError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Invalid OTP. Please try again.')),
            );
          }
        },
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: Builder(
            builder: (context) => Form(
              key: context.read<AuthCubit>().formKey,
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
                              'You need to enter 6-digit code we send to your email adress :',
                          color: Colors.grey,
                          size: 24,
                          weight: FontWeight.w500,
                        ),

                        const Gap(60),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CoustomOtpContainer(
                              controller: context
                                  .read<AuthCubit>()
                                  .otpController1,
                              onChanged: (p0) {
                                if (p0.length == 1) {
                                  FocusScope.of(context).nextFocus();
                                }
                              },
                            ),
                            CoustomOtpContainer(
                              controller: context
                                  .read<AuthCubit>()
                                  .otpController2,
                              onChanged: (p0) {
                                if (p0.length == 1) {
                                  FocusScope.of(context).nextFocus();
                                }
                              },
                            ),
                            CoustomOtpContainer(
                              controller: context
                                  .read<AuthCubit>()
                                  .otpController3,
                              onChanged: (p0) {
                                if (p0.length == 1) {
                                  FocusScope.of(context).nextFocus();
                                }
                              },
                            ),
                            CoustomOtpContainer(
                              controller: context
                                  .read<AuthCubit>()
                                  .otpController4,
                              onChanged: (p0) {
                                if (p0.length == 1) {
                                  FocusScope.of(context).nextFocus();
                                }
                              },
                            ),
                            CoustomOtpContainer(
                              controller: context
                                  .read<AuthCubit>()
                                  .otpController5,
                              onChanged: (p0) {
                                if (p0.length == 1) {
                                  FocusScope.of(context).nextFocus();
                                }
                              },
                            ),
                            CoustomOtpContainer(
                              controller: context
                                  .read<AuthCubit>()
                                  .otpController6,
                              onChanged: (p0) {
                                if (p0.length == 1) {
                                  FocusScope.of(context).nextFocus();
                                }
                              },
                            ),
                          ],
                        ),
                        const Gap(100),
                        CoustomButton(
                          title: 'Save',
                          onTap: () {
                            print('EMAIL SENT TO OTP: "$email"');

                            context.read<AuthCubit>().otp(
                              email: email,
                              otp:
                                  context
                                      .read<AuthCubit>()
                                      .otpController1
                                      .text +
                                  context
                                      .read<AuthCubit>()
                                      .otpController2
                                      .text +
                                  context
                                      .read<AuthCubit>()
                                      .otpController3
                                      .text +
                                  context
                                      .read<AuthCubit>()
                                      .otpController4
                                      .text +
                                  context
                                      .read<AuthCubit>()
                                      .otpController5
                                      .text +
                                  context.read<AuthCubit>().otpController6.text,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

  // Future<void> verifyOtp() async {
  //   if (_formKey.currentState!.validate()) {
  //     final otp =
  //         _otpController1.text +
  //         _otpController2.text +
  //         _otpController3.text +
  //         _otpController4.text +
  //         _otpController5.text +
  //         _otpController6.text;
  //     final success = await authRepo.verifyOtp(widget.email, otp);
  //     if (success) {
  //       Navigator.push(
  //         context,
  //         MaterialPageRoute(builder: (context) => LoginView()),
  //       );
  //     } else {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text('Invalid OTP. Please try again.')),
  //       );
  //     }
  //   }
  // }