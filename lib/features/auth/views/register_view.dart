import 'package:ecommerce/core/helper/custom_navigator.dart%20';
import 'package:ecommerce/features/auth/home/views/home_view.dart';
import 'package:ecommerce/onboarding/get_started.view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ecommerce/features/auth/cubit/register/register_cubit.dart';
import 'package:ecommerce/features/auth/cubit/register/register_state.dart';

import 'package:ecommerce/features/auth/home/views/home_wrapper.dart';

class RegisterView extends StatelessWidget {
    RegisterView({super.key});

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => RegisterCubit(),
      child: BlocConsumer<RegisterCubit, RegisterStates>(
        listener: (context, state) {
          if (state is RegisterSuccessState) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Account Created Successfully'), backgroundColor: Colors.green),);
              goTo(context,MainWrapper(),NavigatorType.pushReplacement);
            
            
          }
          if (state is RegisterErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error), backgroundColor: Colors.red),
            );
          }
        },
        builder: (context, state) {
          var cubit = RegisterCubit.get(context);

          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
                onPressed: () => goTo(context, GetStartedView(),NavigatorType.pushReplacement),
              ),
            ),
            body: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Form(
                  key: _formKey,
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 10),
                        const Text(
                          'Create an\naccount',
                          style: TextStyle(fontSize: 36, fontWeight: FontWeight.w700, height: 1.3),
                        ),
                        const SizedBox(height: 30),
                    
                        
                        TextFormField(
                          controller: _nameController,
                          keyboardType: TextInputType.name,
                          decoration: _inputDecoration(hint: 'Full Name', icon: Icons.person),
                        ),
                        const SizedBox(height: 16),
                    
                        
                        TextFormField(
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          decoration: _inputDecoration(hint: 'Phone', icon: Icons.phone),
                        ),
                        const SizedBox(height: 16),
                    
                      
                        TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: _inputDecoration(hint: 'Email', icon: Icons.email),
                        ),
                        const SizedBox(height: 16),
                    
                        
                        TextFormField(
                          controller: _passwordController,
                          obscureText: cubit.isPasswordHidden,
                          decoration: _inputDecoration(
                            hint: 'Password',
                            icon: Icons.lock,
                            suffix: IconButton(
                              icon: Icon(cubit.isPasswordHidden ? Icons.visibility_off : Icons.visibility, color: Colors.grey),
                              onPressed: () => cubit.changePasswordVisibility(),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                    
                        
                        TextFormField(
                          controller: _confirmPasswordController,
                          obscureText: cubit.isConfirmPasswordHidden,
                          decoration: _inputDecoration(
                            hint: 'Confirm Password',
                            icon: Icons.lock_outline,
                            suffix: IconButton(
                              icon: Icon(cubit.isConfirmPasswordHidden ? Icons.visibility_off : Icons.visibility, color: Colors.grey),
                              onPressed: () => cubit.changeConfirmPasswordVisibility(),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                    
                        
                        Text(
                          'By clicking the Register button, you agree to the public offer',
                          style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                        ),
                        const SizedBox(height: 30),
                    
                        
                        SizedBox(
                          width:317,
                          height: 55,
                          child: state is RegisterLoadingState
                              ? const Center(child: CircularProgressIndicator(color: Color(0xFFF83758)))
                              : ElevatedButton(
                                  onPressed: () {
                                    if (_formKey.currentState!.validate()) {
                                      cubit.userRegister(
                                        name: _nameController.text,
                                        phone: _phoneController.text,
                                        email: _emailController.text,
                                        password: _passwordController.text,
                                      );
                                    }
                                    
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFFF83758), 
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                    elevation: 0,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal:8,vertical: 16 ),
                                    child: const Text(
                                      'Create Account',
                                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.white),
                                    ),
                                  ),
                                ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  
  InputDecoration _inputDecoration({required String hint, required IconData icon, Widget? suffix}) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, color: Colors.grey),
      suffixIcon: suffix,
      filled: true,
      fillColor: Colors.grey.shade100,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none,
      ),
    );
  }
}
