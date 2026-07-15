import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../model/product_model.dart';

part 'product_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  final Dio dio = Dio();

  Future<void> getProducts({int? categoryId}) async {
    emit(HomeLoading());

    try {
      emit(HomeLoading());

      final response = await dio.get(
        "https://api.escuelajs.co/api/v1/products",
      );

      List<ProductModel> products = (response.data as List)
          .map((e) => ProductModel.fromJson(e))
          .toList();

      emit(HomeSuccess(products));
    } catch (e) {
      emit(HomeFailure(e.toString()));
    }
  }
}
