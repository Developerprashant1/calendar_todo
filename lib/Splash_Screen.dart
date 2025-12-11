import 'dart:async';

import 'package:calendar_todo/Ui_Helper.dart';
import 'package:calendar_todo/login_Screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Splash_Screen extends StatefulWidget {
  @override
  State<Splash_Screen> createState() => _Splash_ScreenState();
}

class _Splash_ScreenState extends State<Splash_Screen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();


    // Animation setup
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1), // Zoom duration
    );

    _animation = Tween<double>(begin: 0.5, end: 0.9).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInExpo));

    _controller.forward(); // Start animation

    // Navigate after delay
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginScreen()));
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(color: mColors.white),
        child: SafeArea(
          child: Center(child: ScaleTransition(scale: _animation, child: Image.asset("assets/images/logo.png", width: 250))),
        ),
      ),
    );
  }
}
