import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/features/auth/data/auth_repo.dart';
import 'package:dropp_app/features/auth/views/login_view.dart';
import 'package:dropp_app/features/auth/widgets/cousom_text_feild.dart';
import 'package:dropp_app/shared/coustom_button.dart';
import 'package:dropp_app/shared/coustom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class RestPasswordView extends StatefulWidget {
  const RestPasswordView({super.key, required this.email, required this.otp});
  final String email;
  final String otp;

  @override
  State<RestPasswordView> createState() => _RestPasswordViewState();
}

class _RestPasswordViewState extends State<RestPasswordView> {
  final TextEditingController _Resetcontroller = TextEditingController();
  bool isPassword = true;
  final AuthRepo authRepo = AuthRepo();
  Future<void> restpassword() async {
    final success = await authRepo.resetPassword(
      widget.email,
      widget.otp,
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cB,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Gap(60),
          CoustomText(
            text: 'Reset Password',
            color: AppColors.cW,
            size: 24,
            weight: FontWeight.w900,
          ),
          Gap(15),
          const CoustomText(
            text: 'New Password :',
            color: Colors.grey,
            size: 24,
            weight: FontWeight.w500,
          ),
          Gap(40),
          CousomTextFeild(
            controller: _Resetcontroller,
            text: 'New Password',
            obscureText: isPassword,
            suffixIcon: IconButton(
              onPressed: () => setState(() {
                isPassword = !isPassword;
              }),
              icon: Icon(CupertinoIcons.eye),
            ),
          ),
          Gap(40),
          CoustomButton(title: 'Save', onTap: restpassword),
        ],
      ),
    );
  }
}
