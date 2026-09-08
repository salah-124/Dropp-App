import 'package:dropp_app/features/auth/cubit/auth_cubit.dart';
import 'package:dropp_app/splash_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(DroppApp());
}

class DroppApp extends StatelessWidget {
  const DroppApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (context) => AuthCubit())],

      child: MaterialApp(debugShowCheckedModeBanner: false, home: SplashView()),
    );
  }
}
