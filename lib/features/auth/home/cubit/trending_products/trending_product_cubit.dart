import 'package:ecommerce/core/helper/network/api_helper.dart';
import 'package:ecommerce/core/helper/network/end_points.dart';
import 'package:ecommerce/features/auth/data/model/product_model.dart';
import 'package:ecommerce/features/auth/home/cubit/trending_products/trending_product_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class TrendingCubit extends Cubit<TrendingStates> {
  TrendingCubit() : super(TrendingInitialState());

  static TrendingCubit get(context) => BlocProvider.of(context);

  List<ProductModel> products = [];

  void getTrendingProducts() async {
    emit(TrendingLoadingState());

    var result = await ApiHelper.get(
      endPoint: EndPoints.newProduct, //متنسيش تغيريها
    );

    result.fold(
      (error) {
        emit(TrendingErrorState(error));
      },
      (data) {
        products = (data['products'] as List)
            .map((e) => ProductModel.fromJson(e))
            .toList();

        emit(TrendingSuccessState(products));
      },
    );
  }
}