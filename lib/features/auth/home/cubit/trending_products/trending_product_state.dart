
import 'package:ecommerce/features/auth/data/model/product_model.dart';

abstract class TrendingStates {}

class TrendingInitialState extends TrendingStates {}

class TrendingLoadingState extends TrendingStates {}

class TrendingSuccessState extends TrendingStates {
  final List<ProductModel> products;

  TrendingSuccessState(this.products);
}

class TrendingErrorState extends TrendingStates {
  final String error;

  TrendingErrorState(this.error);
}