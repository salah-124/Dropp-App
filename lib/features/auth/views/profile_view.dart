import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/features/auth/cubit/auth_cubit.dart';
import 'package:dropp_app/features/auth/views/login_view.dart';
import 'package:dropp_app/features/auth/views/privacy_view.dart';
import 'package:dropp_app/features/auth/views/terms&conditions_view.dart';
import 'package:dropp_app/features/auth/widgets/coustom_profile_button.dart';
import 'package:dropp_app/features/auth/widgets/coustom_profile_details.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({
    super.key,
    required this.onToggleTheme,
    required this.isDark,
  });

  final VoidCallback onToggleTheme;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit()..profile(),
      child: Builder(
        builder: (context) => Scaffold(
          backgroundColor: AppColors.cB,
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(100),
                BlocBuilder<AuthCubit, AuthCubitState>(
                  builder: (context, state) {
                    if (state is AuthCubitLoading) {
                      return const Center(
                        child: CupertinoActivityIndicator(color: Colors.white),
                      );
                    }

                    return Center(
                      child: CoustomProfileDetails(
                        image: 'assets/me.jpg',
                        name:
                            context.read<AuthCubit>().profileData?.fullName ??
                            '',
                        address:
                            context.read<AuthCubit>().profileData?.email ?? '',
                      ),
                    );
                  },
                ),
                Gap(60),
                CoustomProfileButton(
                  title: 'Light&Dark Theme',
                  buttonWidget: Switch(
                    value: isDark,
                    onChanged: (_) {
                      onToggleTheme();
                    },
                    activeColor: AppColors.cB,
                    inactiveThumbColor: Colors.grey,
                    inactiveTrackColor: Colors.grey.shade300,
                  ),
                ),
                const Gap(20),
                CoustomProfileButton(
                  title: 'Change Password',
                  buttonWidget: IconButton(
                    onPressed: () {},
                    icon: Icon(
                      CupertinoIcons.forward,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const Gap(20),
                CoustomProfileButton(
                  title: 'Privacy',
                  buttonWidget: IconButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => PrivacyView()),
                    ),
                    icon: Icon(
                      CupertinoIcons.forward,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const Gap(20),
                CoustomProfileButton(
                  title: 'Terms & Conditions',
                  buttonWidget: IconButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => TermsconditionsView(),
                      ),
                    ),
                    icon: Icon(
                      CupertinoIcons.forward,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const Gap(20),
                CoustomProfileButton(
                  title: 'Sign Out',
                  buttonWidget: IconButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LoginView()),
                      );
                    },
                    icon: Icon(
                      CupertinoIcons.forward,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}







//  ProfileModel? profile;
//   bool isLoading = false;

//   final AuthRepo authRepo = AuthRepo();

//   Future<void> getProfilData() async {
//     setState(() {
//       isLoading = true;
//     });

//     try {
//       final response = await authRepo.getProfile();

//       if (!mounted) return;

//       setState(() {
//         profile = response;
//         isLoading = false;
//       });
//     } catch (e) {
//       print('Get Profile Error: $e');

//       if (!mounted) return;

//       setState(() {
//         isLoading = false;
//       });
//     }
//   }

//   @override
//   void initState() {
//     getProfilData();
//     super.initState();
//   }