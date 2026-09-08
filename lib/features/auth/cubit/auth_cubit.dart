import 'package:bloc/bloc.dart';
import 'package:dropp_app/core/constans/app_colors.dart';
import 'package:dropp_app/core/network/api_error.dart';
import 'package:dropp_app/features/auth/data/auth_repo.dart';
import 'package:dropp_app/features/auth/data/profile_model.dart';
import 'package:flutter/material.dart';

part 'auth_cubit_state.dart';

class AuthCubit extends Cubit<AuthCubitState> {
  AuthCubit() : super(AuthCubitInitial());
  final TextEditingController NameController = TextEditingController();
  final TextEditingController LastNameController = TextEditingController();
  final TextEditingController EmailController = TextEditingController();
  final TextEditingController PasswordController = TextEditingController();
  final TextEditingController otpController1 = TextEditingController();
  final TextEditingController otpController2 = TextEditingController();
  final TextEditingController otpController3 = TextEditingController();
  final TextEditingController otpController4 = TextEditingController();
  final TextEditingController otpController5 = TextEditingController();
  final TextEditingController otpController6 = TextEditingController();
  final TextEditingController Resetcontroller = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final AuthRepo authRepo = AuthRepo();
  bool isPressedLogIn = false;
  bool isPressedSignUp = false;
  bool pssword = true;
  ProfileModel? profileData;
  bool isDark = false;
  // Hide Password
  void hidePassword() {
    pssword = !pssword;
    emit(AuthCubitInitial());
  }

  // Dark & White
  void toggleTheme() {
    isDark = !isDark;
    AppColors.cB = isDark ? Colors.white : Colors.black;
    AppColors.cW = isDark ? Colors.black : Colors.white;
    emit(AuthCubitInitial());
  }

  // LogIn
  Future<void> login({required String email, required String password}) async {
    emit(AuthCubitLoading());
    if (formKey.currentState!.validate())
      try {
        await authRepo.login(email, password);
        emit(AuthCubitSuccess());
      } catch (e) {
        String errorMessage = 'Somthing Went Wrong';
        if (e is ApiError) {
          errorMessage = e.message;
        }
        emit(AuthCubitError(errorMessage));
      }
  }

  // Sign Up

  Future<void> signUp({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    emit(AuthCubitLoading());
    if (formKey.currentState!.validate())
      try {
        await authRepo.signUp(firstName, lastName, email, password);
        emit(AuthCubitSuccess());
      } catch (e) {
        String errorMessage = 'Somthing Went Wrong';
        if (e is ApiError) {
          errorMessage = e.message;
        }
        emit(AuthCubitError(errorMessage));
      }
  }

  // OTP

  Future<void> otp({required String email, required String otp}) async {
    emit(AuthCubitLoading());
    if (formKey.currentState!.validate())
      try {
        await authRepo.verifyOtp(email, otp);
        emit(AuthCubitSuccess());
      } catch (e) {
        String errorMessage = 'Somthing Went Wrong';
        if (e is ApiError) {
          errorMessage = e.message;
        }
        emit(AuthCubitError(errorMessage));
      }
  }

  // Profile

  Future<void> profile() async {
    emit(AuthCubitLoading());
    try {
      profileData = await authRepo.getProfile();
      emit(AuthCubitSuccess());
    } catch (e) {
      String errorMessage = 'Somthing Went Wrong';
      if (e is ApiError) {
        errorMessage = e.message;
      }
      emit(AuthCubitError(errorMessage));
    }
  }
}
