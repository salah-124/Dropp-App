import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/features/auth/cubit/auth_cubit.dart';
import 'package:dropp_app/features/auth/views/forget_password_view.dart';
import 'package:dropp_app/features/auth/views/login_view.dart';
import 'package:dropp_app/features/auth/views/otb_view_for_sign_up.dart';
import 'package:dropp_app/features/auth/widgets/cousom_text_feild.dart';
import 'package:dropp_app/features/auth/widgets/coustom_auth_button.dart';
import 'package:dropp_app/features/auth/widgets/coustom_forget_password.dart';
import 'package:dropp_app/features/auth/widgets/coustom_icon_login.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/svg.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: Builder(
        builder: (context) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Form(
            key: context.read<AuthCubit>().formKey,
            child: BlocListener<AuthCubit, AuthCubitState>(
              listener: (context, state) {
                if (state is AuthCubitSuccess) {
                  final email = context
                      .read<AuthCubit>()
                      .EmailController
                      .text
                      .trim();
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => OtbViewForSignUp(email: email),
                    ),
                  );
                }
                if (state is AuthCubitError) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.message)));
                }
              },
              child: GestureDetector(
                onTap: () {
                  FocusScope.of(context).unfocus();
                },
                child: Scaffold(
                  backgroundColor: AppColors.cB,
                  body: Center(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Gap(70),
                          SvgPicture.asset('assets/Dropp_Logo.svg'),
                          Gap(100),
                          CousomTextFeild(
                            controller: context
                                .read<AuthCubit>()
                                .NameController,
                            text: 'Name',
                            obscureText: context.read<AuthCubit>().pssword!,
                          ),
                          Gap(20),
                          CousomTextFeild(
                            controller: context
                                .read<AuthCubit>()
                                .LastNameController,
                            text: 'Last Name',
                            obscureText: context.read<AuthCubit>().pssword!,
                          ),
                          Gap(20),
                          CousomTextFeild(
                            controller: context
                                .read<AuthCubit>()
                                .EmailController,
                            text: 'Email',
                            obscureText: context.read<AuthCubit>().pssword!,
                          ),
                          Gap(20),
                          BlocBuilder<AuthCubit, AuthCubitState>(
                            builder: (context, state) {
                              return CousomTextFeild(
                                controller: context
                                    .read<AuthCubit>()
                                    .PasswordController,
                                text: 'Password',
                                obscureText: context.read<AuthCubit>().pssword,
                                suffixIcon: IconButton(
                                  onPressed: context
                                      .read<AuthCubit>()
                                      .hidePassword,
                                  icon: Icon(CupertinoIcons.eye),
                                ),
                              );
                            },
                          ),
                          Gap(40),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CoustomAuthButton(
                                onTap: () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => LoginView(),
                                    ),
                                  );
                                },
                                text: 'LogIn',
                                textColor:
                                    context.read<AuthCubit>().isPressedLogIn
                                    ? AppColors.cW
                                    : AppColors.cB,
                                color: context.read<AuthCubit>().isPressedLogIn
                                    ? AppColors.cB
                                    : AppColors.cW,
                              ),
                              BlocBuilder<AuthCubit, AuthCubitState>(
                                builder: (context, state) {
                                  final loading = state is AuthCubitLoading;
                                  return loading
                                      ? CupertinoActivityIndicator(
                                          color: AppColors.cW,
                                        )
                                      : CoustomAuthButton(
                                          onTap: () {
                                            context.read<AuthCubit>().signUp(
                                              firstName: context
                                                  .read<AuthCubit>()
                                                  .NameController
                                                  .text,
                                              lastName: context
                                                  .read<AuthCubit>()
                                                  .LastNameController
                                                  .text,
                                              email: context
                                                  .read<AuthCubit>()
                                                  .EmailController
                                                  .text,
                                              password: context
                                                  .read<AuthCubit>()
                                                  .PasswordController
                                                  .text,
                                            );
                                          },
                                          text: 'SignUp',
                                          textColor:
                                              context
                                                  .read<AuthCubit>()
                                                  .isPressedSignUp
                                              ? AppColors.cW
                                              : AppColors.cB,
                                          color:
                                              context
                                                  .read<AuthCubit>()
                                                  .isPressedSignUp
                                              ? AppColors.cB
                                              : AppColors.cW,
                                        );
                                },
                              ),
                            ],
                          ),
                          Gap(18),
                          CoustomForgetPassword(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ForgetPasswordView(),
                              ),
                            ),
                          ),
                          Gap(60),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CoustomIconLogin(
                                logo: 'assets/google-icon-logo-svgrepo-com.svg',
                                onTap: () {},
                              ),
                              Gap(35),
                              CoustomIconLogin(
                                logo: 'assets/facebook-3-logo-svgrepo-com.svg',
                                onTap: () {},
                              ),
                              Gap(35),
                              CoustomIconLogin(
                                color: AppColors.cW,
                                logo: 'assets/apple-black-logo-svgrepo-com.svg',
                                onTap: () {},
                              ),
                            ],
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
      ),
    );
  }
}

  // AuthRepo authRepo = AuthRepo();
  // Future<void> signUp() async {
  //   try {
  //     if (_formKey.currentState!.validate()) {
  //       setState(() {
  //         isLoading = true;
  //       });
  //       final user = await authRepo.signUp(
  //         _NameController.text.trim(),
  //         _LastNameController.text.trim(),
  //         _EmailController.text.trim(),
  //         _PasswordController.text.trim(),
  //       );
  //       if (user != null) {
  //         Navigator.push(
  //           context,
  //           MaterialPageRoute(
  //             builder: (context) =>
  //                 OtbViewForSignUp(email: _EmailController.text.trim()),
  //           ),
  //         );
  //       }
  //     }
  //   } catch (e) {
  //     setState(() {
  //       isLoading = false;
  //     });

  //     String errorMessage = 'Error In Register';

  //     if (e is ApiError) {
  //       errorMessage = e.message;
  //     }

  //     ScaffoldMessenger.of(
  //       context,
  //     ).showSnackBar(SnackBar(content: Text(errorMessage)));
  //   }
  // }