import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Simulate initialization (e.g., load data, check auth)
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(
        context,
        '/home',
      ); // Navigate to main screen
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Match native splash color
      body: Center(
        child:
            Image.asset(
                  'assets/images/logo.jpg',
                  width: 200, // Adjust size
                )
                .animate()
                .fadeIn(duration: 1000.ms)
                .scale(), // Fade-in and scale animation
      ),
    );
  }
}
