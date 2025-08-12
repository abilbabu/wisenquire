import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:wisenquire/utils/constants/image_constants.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 5)).then((_) {
      // ignore: use_build_context_synchronously
      context.go("/login"); // login screen push
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(height: 400, ImageConstants.Logo),
      ),
    );
  }
}
