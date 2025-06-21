import 'package:car_rental_flutter/core/route_generator.dart';
import 'package:car_rental_flutter/core/utils/route_const.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override

  void initState() {
    super.initState();
    // Navigate to next screen after 2 seconds
    Future.delayed(const Duration(seconds: 2), () {
      RouteGenerator.navigateToPage(context, Routes.getStartedRoute);
    });
  }
  
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("images/assets/Logo.jpg", 
            width: MediaQuery.of(context).size.width*0.75,)
          ],
        ),
      ),
    );
  }
}