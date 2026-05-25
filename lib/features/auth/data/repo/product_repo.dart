//import 'package:dio/dio.dart';
import'package:ecommerce/features/auth/data/model/product_model.dart';

import 'package:dartz/dartz.dart'; 
import'package:ecommerce/core/helper/network/api_helper.dart';
import'package:ecommerce/core/helper/network/end_points.dart';

class ProductsRepository {
  // دالة تجلب المنتجات وتعيد إما String (في حالة الخطأ) أو List<ProductModel> (في حالة النجاح)
  Future<Either<String, List<ProductModel>>> getProducts() async {
    final result = await ApiHelper.get(
      endPoint: EndPoints.getProduct, // تأكدي أن قيمتها داخل ملف الـ EndPoints هي 'products' وليست 'new_product'
      isProtected: true,
    );

    return result.fold(
      (error) => Left(error), // تمرير الخطأ كما هو
      (data) {
        // تحويل البيانات هنا داخل الـ Repo
        final List productsList = data['products'] as List;
        final products = productsList.map((e) => ProductModel.fromJson(e)).toList();
        return Right(products);
      },
    );
  }
}