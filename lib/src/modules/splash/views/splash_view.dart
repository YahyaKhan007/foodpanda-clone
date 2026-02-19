import 'package:flutter/material.dart';
import 'package:foodpandaclome/src/core/utils/app_colors.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    // Controller is already injected in bindings
    // But safe to find or put here if needed, keeping simple
    // Logic is in onReady of controller

    return Scaffold(
      backgroundColor: AppColors.textPrimary, // Dark Grey
      body: Center(
        child: Image.asset(
          'assets/gifs/splash_icon.gif',
          // width: 200,
          // height: 200,
        ),
      ),
    );
  }
}
