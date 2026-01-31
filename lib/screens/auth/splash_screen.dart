/*9import 'package:flutter/material.dart';
import '../../utils/colors.dart';
import 'dart:async';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Navigate after 3 seconds
    Timer(const Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    });
  }
  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: AppColors.white,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo!
              Image.asset('assets/images/FJ_logo_Cur[1].jpg', width: 120, height: 120),
              const SizedBox(height: 24),
              Text(
                'FJ Electric Scooters',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      color: AppColors.gold,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 10),
              Text(
                'Kozhikode Rentals',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.bronze,
                    ),
              ),
              const SizedBox(height: 30),
              const CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.gold)),
            ],
          ),
        ),
      );
}
*/