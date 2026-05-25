import 'package:ecommerce/features/auth/data/model/product_model.dart';

abstract class HomeStates {}

class HomeInitialState extends HomeStates {}

class HomeLoadingState extends HomeStates {}

class HomeSuccessState extends HomeStates {
  
  final List<ProductModel> products;
  HomeSuccessState(this.products);
}

class HomeErrorState extends HomeStates {
  final String error;
  HomeErrorState(this.error);
}