import 'package:ecommerce/core/helper/cache/cache_keys.dart';
import'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ecommerce/features/auth/data/repo/auth_repo.dart';
import 'package:ecommerce/features/auth/cubit/login/login_state.dart';
//import 'package:ecommerce/features/auth/data/model/user_model.dart';
import 'package:ecommerce/core/helper/cache/cache_helper.dart';
//import 'package:ecommerce/core/helper/cache/cache_keys.dart';
class LoginCubit extends Cubit<LoginStates> {
  LoginCubit():super(LoginInitial());
  final AuthRepo repo=AuthRepo();
  static LoginCubit get(context)=>BlocProvider.of(context);
  onloginpressed({required String email, required String password})async{
    emit(LoginLoading());
  
  var result = await repo.login(email: email, password: password);
    result.fold(
      (error){
        emit(LoginFailure(error));
      }, 
      (userModel)async{
        if(userModel.accessToken!=null){
        await CacheHelper.setValue(key:CacheKeys.accessToken, value: userModel.accessToken);
      }
        emit(LoginSuccess(userModel));
      });
  
  
}}