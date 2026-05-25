import 'package:ecommerce/features/auth/data/model/user_model.dart';
abstract class LoginStates {}
class LoginInitial extends LoginStates {}
class LoginLoading extends LoginStates {}
class LoginSuccess extends LoginStates {
  final UserModel userModel;
  LoginSuccess( this.userModel);
}
class LoginFailure extends LoginStates {
  final String error;
  LoginFailure(this.error);
}