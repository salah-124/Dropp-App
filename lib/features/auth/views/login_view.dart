import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/features/auth/cubit/auth_cubit.dart';
import 'package:dropp_app/features/auth/views/forget_password_view.dart';
import 'package:dropp_app/features/auth/views/signup_view.dart';
import 'package:dropp_app/features/auth/widgets/cousom_text_feild.dart';
import 'package:dropp_app/features/auth/widgets/coustom_auth_button.dart';
import 'package:dropp_app/features/auth/widgets/coustom_forget_password.dart';
import 'package:dropp_app/features/auth/widgets/coustom_icon_login.dart';
import 'package:dropp_app/root.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: Builder(
        builder: (context) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Form(
              key: context.read<AuthCubit>().formKey,
              child: BlocListener<AuthCubit, AuthCubitState>(
                listener: (context, state) {
                  if (state is AuthCubitSuccess) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => Root()),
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
                            const Gap(80),
                            SvgPicture.asset('assets/Dropp_Logo.svg'),
                            const Gap(140),
                            CousomTextFeild(
                              controller:
                                  context.read<AuthCubit>().EmailController,
                              text: 'Email',
                              obscureText:
                                  !context.read<AuthCubit>().pssword,
                            ),
                            const Gap(20),
                            BlocBuilder<AuthCubit, AuthCubitState>(
                              builder: (context, state) {
                                return CousomTextFeild(
                                  controller: context
                                      .read<AuthCubit>()
                                      .PasswordController,
                                  text: 'Password',
                                  obscureText:
                                      context.read<AuthCubit>().pssword,
                                  suffixIcon: IconButton(
                                    onPressed: context
                                        .read<AuthCubit>()
                                        .hidePassword,
                                    icon: Icon(CupertinoIcons.eye),
                                  ),
                                );
                              },
                            ),
                            const Gap(40),
                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                BlocBuilder<AuthCubit, AuthCubitState>(
                                  builder: (context, state) {
                                    final loading =
                                        state is AuthCubitLoading;
                                    return loading
                                        ? CupertinoActivityIndicator(
                                            color: AppColors.cW,
                                          )
                                        : CoustomAuthButton(
                                            onTap: () {
                                              context
                                                  .read<AuthCubit>()
                                                  .login(
                                                    email: context
                                                        .read<AuthCubit>()
                                                        .EmailController
                                                        .text
                                                        .trim(),
                                                    password: context
                                                        .read<AuthCubit>()
                                                        .PasswordController
                                                        .text,
                                                  );
                                            },
                                            text: 'LogIn',
                                            textColor:
                                                context
                                                        .read<AuthCubit>()
                                                        .isPressedLogIn
                                                    ? AppColors.cW
                                                    : AppColors.cB,
                                            color:
                                                context
                                                        .read<AuthCubit>()
                                                        .isPressedLogIn
                                                    ? AppColors.cB
                                                    : AppColors.cW,
                                          );
                                  },
                                ),
                                CoustomAuthButton(
                                  onTap: () {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const SignupView(),
                                      ),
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
                                ),
                              ],
                            ),
                            const Gap(18),
                            CoustomForgetPassword(
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const ForgetPasswordView(),
                                ),
                              ),
                            ),
                            const Gap(60),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CoustomIconLogin(
                                  logo:
                                      'assets/google-icon-logo-svgrepo-com.svg',
                                  onTap: () {},
                                ),
                                Gap(35),
                                CoustomIconLogin(
                                  logo:
                                      'assets/facebook-3-logo-svgrepo-com.svg',
                                  onTap: () {},
                                ),
                                Gap(35),
                                CoustomIconLogin(
                                  color: AppColors.cW,
                                  logo:
                                      'assets/apple-black-logo-svgrepo-com.svg',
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
          );
        },
      ),
    );
  }
}









  // AuthRepo authRepo = AuthRepo();
  // Future<void> login() async {
  //   try {
  //     if (_formKey.currentState!.validate()) {
  //       setState(() {
  //         isLoading = true;
  //       });

  //       final user = await authRepo.login(
  //         _EmailController.text.trim(),
  //         _PasswordController.text.trim(),
  //       );

  //       if (user != null) {
  //         if (!mounted) return;

  //         ScaffoldMessenger.of(
  //           context,
  //         ).showSnackBar(const SnackBar(content: Text('Login Successful')));

  //         print('USER NOT NULL');
  //         print('Access Token: ${user.accessToken}');
  //         print('Refresh Token: ${user.refreshToken}');
  //         print('Expires At: ${user.expiresAtUtc}');

  //         Navigator.pushReplacement(
  //           context,
  //           MaterialPageRoute(builder: (context) => Root()),
  //         );
  //       } else {
  //         if (!mounted) return;

  //         setState(() {
  //           isLoading = false;
  //         });
  //       }
  //     }
  //   } catch (e) {
  //     if (!mounted) return;

  //     setState(() {
  //       isLoading = false;
  //     });

  //     String errorMessage = 'Error In Login';

  //     if (e is ApiError) {
  //       errorMessage = e.message;
  //     }

  //     ScaffoldMessenger.of(
  //       context,
  //     ).showSnackBar(SnackBar(content: Text(errorMessage)));
  //   }
  // }
