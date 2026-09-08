import 'dart:async';

import 'package:dropp_app/core/utils/pref_helper.dart';
import 'package:dropp_app/features/auth/views/login_view.dart';
import 'package:dropp_app/features/onBoarding/views/onboarding.dart';
import 'package:dropp_app/root.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  Future<void> checkLogin() async {
    final token = await PrefHelper.getToken();

    if (!mounted) return;

    if (token != null && token.isNotEmpty) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Root()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginView()),
      );
    }
  }

  @override
  void initState() {
    Timer.periodic(
      Duration(seconds: 3),
      (timer) => Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Onboarding()),
      ),
    );
    checkLogin();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [SvgPicture.asset('assets/Dropp_Logo.svg')],
        ),
      ),
    );
  }
}
