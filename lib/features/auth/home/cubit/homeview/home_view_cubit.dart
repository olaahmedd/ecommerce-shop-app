
import 'package:ecommerce/features/auth/data/model/product_model.dart';
import 'package:ecommerce/features/auth/data/repo/product_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ecommerce/features/auth/home/cubit/homeview/home_view_state.dart';



class HomeCubit extends Cubit<HomeStates> {
  final ProductsRepository productsRepository;
  List<ProductModel> products = [];
  HomeCubit(this.productsRepository) : super(HomeInitialState());

  static HomeCubit get(context) => BlocProvider.of(context);

  

  void getHomeData() async {
    emit(HomeLoadingState());

    var result = await productsRepository.getProducts();

    result.fold(
      (error) {
        emit(HomeErrorState(error));
      },
      (successProducts) {
        
        products = successProducts; 
        emit(HomeSuccessState(products));
      },
    );
  }
}