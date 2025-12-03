import 'dart:async';
import 'package:flutter/material.dart';
import 'package:gggg/screens/Onboarding_screen.dart';
import 'package:gggg/screens/login_screen.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: SplashScreen(),
  ));
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    //after 3 second go to login page
    Timer(Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => OnboardingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: Center(
        child: Stack(
          children: [
            Center(child: Image.asset("assets/Animated.png")),
            Center(child: Image.asset("assets/Logo.png")),
          ],
        ),
      ),
    );
  }
}

