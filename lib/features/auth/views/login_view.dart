//import 'package:ecommerce/core/helper/custom_navigator.dart';
import 'package:ecommerce/core/helper/custom_navigator.dart';
import 'package:ecommerce/features/auth/home/views/home_view.dart';
import 'package:ecommerce/onboarding/get_started.view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ecommerce/features/auth/cubit/login/login_cubit.dart';
import'package:ecommerce/features/auth/cubit/login/login_state.dart';

import 'package:ecommerce/features/auth/home/views/home_wrapper.dart';
class LoginView extends StatelessWidget {
  LoginView({super.key});
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(),
      child:BlocConsumer<LoginCubit,LoginStates>(
        listener: (context,state){
          if(state is LoginSuccess){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Login successfully'),backgroundColor: Colors.green,),);
          goTo(context, MainWrapper(),NavigatorType.pushReplacement);
          
          
        }
        if (state is LoginFailure) {
            
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error), backgroundColor: Colors.red),
            );
          }
          },
          builder: (context,state){
            var cubit=LoginCubit.get(context);
            return Scaffold(
              backgroundColor:Colors.white,
              appBar:AppBar(backgroundColor: Colors.white
              ,elevation: 0,
              leading: IconButton(onPressed: (){
                goTo(context, GetStartedView(),NavigatorType.pushReplacement);
              }, icon:Icon( Icons.arrow_back_ios_new,color: Colors.black,),),),
              body: SafeArea(
                child:SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Form(
                    key:_formKey,
                    child: Column(
                      crossAxisAlignment:CrossAxisAlignment.start,
                      children: [
                      const SizedBox(height: 20),
                      const Text(
                        'Welcome\nBack!',
                        style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, height: 1.3),
                      ),
                      const SizedBox(height: 40),
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value){
                          if (value == null || value.trim().isEmpty) {
                            return 'Email is required';
                        }
                        return null;
                        },
                        decoration: InputDecoration(
                          hintText: 'Email',
                          prefixIcon: const Icon(Icons.email_rounded, color: Colors.grey),
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: _passwordController,
                        obscureText: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Password is required';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          hintText: 'Password',
                          
                          prefixIcon: const Icon(Icons.lock, color: Colors.grey),
                          suffixIcon: IconButton(
                            
                            icon: Icon( Icons.remove_red_eye,
                              color: Colors.grey,
                              
                            ),
                            onPressed: () {
                            },
                          ),
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),
                 SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: state is LoginLoading
                            ? const Center(child: CircularProgressIndicator(color: Color(0xFFF83758)))
                            : ElevatedButton(
                                onPressed: () {
                                  if (_formKey.currentState!.validate()) {
                                    
                                    cubit.onloginpressed(
                                      email:_emailController.text.trim(),
                                      password: _passwordController.text,
                                    ); 
                                  }
                                  
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFF83758),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                  elevation: 0,
                                ),
                                child: const Text(
                                  'Login',
                                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}