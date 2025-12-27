import 'package:e_commerce_application/core/config/assets/app_vectors.dart';
import 'package:e_commerce_application/presentation/auth/signin.dart';
import 'package:e_commerce_application/presentation/splash/bloc/splash_cubit.dart';
import 'package:e_commerce_application/presentation/splash/bloc/splash_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class Splash extends StatelessWidget {
  const Splash({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashCubit, SplashState>(
      listener: (context, state) {
        if (state is UnAuthenticated) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => Signin()),
          );
        }
      },
      child: Scaffold(
        backgroundColor: Colors.purpleAccent,
        body: Center(child: SvgPicture.asset(AppVectors.appLogo)),
      ),
    );
  }
}
