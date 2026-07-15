import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../model/human_model.dart';
part 'human_state.dart';

class HumanCubit extends Cubit<HumanState> {
  HumanCubit() : super(HumanInitial());

  final dio = Dio();

  Future<void> getHuman() async {
    try {
      emit(HumanLoading());
      final Response response = await dio.get(
        "https://api.escuelajs.co/api/v1/users",
      );
      final List<HumanModel> human = (response.data as List)
          .map((e) => HumanModel.fromJson(e))
          .toList();

      emit(HumanSuccess(human));
    } on DioException catch (msg) {
      HumanFailure(msg.message ?? "error");
    } catch (msg) {
      HumanFailure(msg.toString());
    }
  }
}
