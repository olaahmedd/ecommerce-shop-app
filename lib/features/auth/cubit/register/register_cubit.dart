import 'package:flutter_bloc/flutter_bloc.dart';
//import 'package:flutter/material.dart';
import 'package:ecommerce/features/auth/data/repo/auth_repo.dart';
import 'package:ecommerce/features/auth/cubit/register/register_state.dart';


class RegisterCubit extends Cubit<RegisterStates> {
  RegisterCubit() : super(RegisterInitialState());

  static RegisterCubit get(context) => BlocProvider.of(context);

 
  final AuthRepo repo = AuthRepo(); 

  bool isPasswordHidden = true;
  bool isConfirmPasswordHidden = true;

  void changePasswordVisibility() {
    isPasswordHidden = !isPasswordHidden;
    emit(RegisterChangePasswordVisibilityState());
  }

  void changeConfirmPasswordVisibility() {
    isConfirmPasswordHidden = !isConfirmPasswordHidden;
    emit(RegisterChangePasswordVisibilityState());
  }

  
  void userRegister({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    emit(RegisterLoadingState());

    
    var result = await repo.register(email: email, password: password,phone: phone,name: name);

    result.fold(
      (error) {
        
        emit(RegisterErrorState(error));
      },
      (successMessage) {
        
        emit(RegisterSuccessState());
      },
    );
  }
}