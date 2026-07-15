import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:untitled4/cache_helper.dart';
import 'package:untitled4/model/user_model.dart';
part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  final dio = Dio();

  TextEditingController userEmailControl = TextEditingController();
  TextEditingController userPasswordControl = TextEditingController();

  Future<void> login() async {
    try {
      emit(LoginLoading());

      final Response response = await dio.post(
        'https://api.escuelajs.co/api/v1/auth/login',
        data: {
          "email": userEmailControl.text,
          "password": userPasswordControl.text,
        },
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        UserModel user = UserModel.fromJson(response.data);
        if (user.token != null) {
          CacheHelper.saveToken(user.token!);
        } else {
          emit(LoginFailure("no token found"));
        }

        emit(LoginSuccess(user));
      } else {
        emit(LoginFailure("no token"));
      }
    } on DioException catch (e) {
      emit(LoginFailure(e.message ?? "error"));
    } catch (e) {
      emit(LoginFailure(e.toString()));
    }
  }
}
