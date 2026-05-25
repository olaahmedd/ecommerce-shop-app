import 'package:ecommerce/core/helper/custom_navigator.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce/onboarding/views/splash_view2.dart';
class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    Future.delayed(const Duration(seconds: 2)).then((v)async {
      goTo(context, OnboardingScreen(), NavigatorType.pushReplacement);
      }
      
    );
  super.initState(); 
    }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image.asset('images/stylishlogo.png',height: 100,width: 274.99,),
        
        ),
      );
    
  }
}