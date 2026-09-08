import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/features/Favorites/views/favourite.dart';
import 'package:dropp_app/features/auth/cubit/auth_cubit.dart';
import 'package:dropp_app/features/auth/views/profile_view.dart';
import 'package:dropp_app/features/bag/views/bag_view.dart';
import 'package:dropp_app/features/home/views/home_view.dart';
import 'package:dropp_app/features/home/widgets/coustom_button_bar.dart';
import 'package:dropp_app/features/home/widgets/coustom_icon_button_bar.dart';
import 'package:dropp_app/features/shop/views/shop_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  late List<Widget> screens;
  final PageController _pageController = PageController();
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: Builder(
        builder: (context) => Scaffold(
          backgroundColor: AppColors.cB,
          body: Column(
            children: [
              Expanded(
                child: PageView(
                  physics: NeverScrollableScrollPhysics(),
                  controller: _pageController,
                  onPageChanged: (value) {
                    setState(() {
                      index = value;
                    });
                  },
                  children: [
                    HomeView(),
                    ShopView(),
                    Favourite(),
                    BagView(),
                    BlocBuilder<AuthCubit, AuthCubitState>(
                      builder: (context, state) {
                        return ProfileView(
                          isDark: context.read<AuthCubit>().isDark,
                          onToggleTheme: context.read<AuthCubit>().toggleTheme,
                        );
                      },
                    ),
                  ],
                ),
              ),

              CoustomButtonBar(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CoustomIconButtonBar(
                      onTap: () {
                        setState(() {
                          _pageController.jumpToPage(0);
                        });
                      },
                      isActive: index == 0,
                      icon: 'assets/Icon - home.svg',
                      text: 'Home',
                    ),
                    CoustomIconButtonBar(
                      onTap: () {
                        setState(() {
                          _pageController.jumpToPage(1);
                        });
                      },
                      isActive: index == 1,
                      icon: 'assets/Icon - shop.svg',
                      text: 'Shop',
                    ),
                    CoustomIconButtonBar(
                      onTap: () {
                        setState(() {
                          _pageController.jumpToPage(2);
                        });
                      },
                      isActive: index == 2,
                      icon: 'assets/Vector.svg',
                      text: 'Favourite',
                    ),

                    CoustomIconButtonBar(
                      onTap: () {
                        setState(() {
                          _pageController.jumpToPage(3);
                        });
                      },
                      isActive: index == 3,
                      icon: 'assets/Vector (1).svg',
                      text: 'Bag',
                    ),
                    CoustomIconButtonBar(
                      onTap: () {
                        setState(() {
                          _pageController.jumpToPage(4);
                        });
                      },
                      isActive: index == 4,
                      icon: 'assets/Icon - profile.svg',
                      text: 'Profile',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
