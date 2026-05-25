import 'package:ecommerce/features/auth/data/model/user_model.dart';

import 'package:ecommerce/core/helper/cache/cache_helper.dart';
import '../../../../core/helper/cache/cache_keys.dart';
import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/helper/network/api_helper.dart';
import'package:ecommerce/core/helper/network/end_points.dart';

class AuthRepo {
  Future<Either<String, UserModel>> login(
      {required String email, required String password}) async {//لازم ندخل username,password
    // right
    print("DEBUG LOGIN DATA: {'email': $email, 'password': $password}");
    var response = await ApiHelper.post(
      endPoint: EndPoints.login,
      isFormData: true,
      data: {'email': email, 'password': password},//ببعت البيانات لل api 
    );
    return response.fold((error) {
      print("DEBUG LOGIN ERROR FROM SERVER: $error");
      return left(error);
    }, (map) async {
      print("DEBUG LOGIN SUCCESS MAP: $map");
      await CacheHelper.setValue(
          key: CacheKeys.accessToken, value: map[CacheKeys.accessToken]);//خزنت التوكن عشان هحتاجه
      await CacheHelper.setValue(
          key: CacheKeys.refreshToken, value: map[CacheKeys.refreshToken]);//خزنته برضو عشان هحتاجه لو التوكن بقى expired

      return right(UserModel.fromJson(map['user']));//دي البيانات اللي محتاجاها بس من ال response
    });
  }

  Future<Either<String, String>> register({required String email, required String password,required String phone,required String name}) async {
    print("DEBUG REGISTER DATA: {'email': $email, 'password': $password}");
    var response = await ApiHelper.post(
        endPoint: EndPoints.register,
        isFormData: true,
        data: {'email': email, 'password': password,'phone':phone,'name':name});

    return response.fold((error) {
      print("DEBUG REGISTER ERROR: $error");
      return left(error);
    }, (map) {
      print("DEBUG REGISTER SUCCESS MAP: $map");
      return right(map['message']);
    });
  }

  }
