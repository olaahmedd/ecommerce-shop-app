import 'package:ecommerce/features/auth/views/login_view.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce/core/helper/custom_navigator.dart ';
import 'package:ecommerce/features/auth/views/register_view.dart';

class GetStartedView extends StatelessWidget {
  const GetStartedView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('images/unsplash_fouVDmGXoPI.png'), 
                fit: BoxFit.cover,
              ),
            ),
          ),

          
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.1),
                  Colors.black.withValues(alpha: 0.3),
                  Colors.black.withValues(alpha: 0.7),
                ], 
              ), 
            ), 
          ),

          
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end, 
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
              
                  const Text(
                    'You want\nAuthentic, here\nyou go!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.w600, 
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 12),
                  
                  Text(
                    'Find it here, buy it now!',
                    style: TextStyle(
                      color: Color(0xffF2F2F2),
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 30),

                  
                  Center(
                    child: SizedBox(
                      width: 279,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: () {
                          goTo(context, LoginView(), NavigatorType.pushReplacement
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xffF83758),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                          elevation: 0,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                          child: const Text(
                            'Login',
                            style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  
                  SizedBox(
                    width: 279,
                    height: 55,
                    child: OutlinedButton(
                      onPressed: () {
                        goTo(context, RegisterView(), NavigatorType.pushReplacement);
                      },
                      style: OutlinedButton.styleFrom(
                        backgroundColor: Color(0xffFFFFFF),
                        side: const BorderSide(color: Color(0xffF83758), width: 2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                        child: const Text(
                          'Register',
                          style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold, color: Color(0xffF83758)),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}