import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:untitled4/features/auth/login/login_cubit.dart';
import 'package:untitled4/features/auth/register.dart';
import 'package:untitled4/features/navigationBar/nav_bar.dart';
import 'package:untitled4/helpers/app_button.dart';
import 'package:untitled4/helpers/app_colors.dart';
import 'package:untitled4/helpers/app_form_field.dart';
import 'package:untitled4/helpers/app_password_field.dart';
import 'package:untitled4/helpers/app_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocConsumer<LoginCubit, LoginState>(
          listener: (context, state) {
            if (state is LoginFailure) {
              showSnackBar(
                msg: state.msg,
                type: AnimatedSnackBarType.error,
                context: context,
              );
            }
            if (state is LoginSuccess) {
              showSnackBar(
                msg: "login success",
                type: AnimatedSnackBarType.success,
                context: context,
              );
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => Navbar()),
              );
            }
          },
          builder: (context, state) {
            final cubit = context.read<LoginCubit>();
            if (state is LoginLoading) {
              return Center(
                child: CircularProgressIndicator(color: AppColors.primaryColor),
              );
            }
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    SizedBox(height: 10),
                    Container(
                      height: 150,
                      width: .infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: AppColors.primaryColor,
                      ),
                      child: Row(
                        mainAxisAlignment: .spaceAround,
                        children: [
                          Column(
                            mainAxisAlignment: .center,
                            children: [
                              Text(
                                "get winter discount".tr(),
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight(500),
                                ),
                              ),
                              Text(
                                "20% off".tr(),
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 25,
                                  fontWeight: FontWeight(500),
                                ),
                              ),
                              Text(
                                "for children".tr(),
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight(500),
                                ),
                              ),
                            ],
                          ),
                          Image.asset(
                            "assets/images/01dd978f318b065a77b0f2c3eb752665f2fff4b1.png",
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 50),
                    Text(
                      "enter your name".tr(),
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight(500),
                      ),
                    ),
                    SizedBox(height: 5),
                    AppFormField(
                      hintText: "enter name".tr(),
                      controller: cubit.userEmailControl,
                    ),
                    SizedBox(height: 10),
                    Text(
                      "password".tr(),
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight(500),
                      ),
                    ),
                    SizedBox(height: 5),
                    AppPasswordField(
                      hintText: "enter your password".tr(),
                      controller: cubit.userPasswordControl,
                    ),

                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Container(
                          margin: EdgeInsets.symmetric(horizontal: 10),
                          child: Row(
                            spacing: 10,
                            children: [
                              Icon(
                                Icons.check_box_outline_blank_rounded,
                                color: Colors.blue,
                              ),
                              Text("remember me".tr()),
                            ],
                          ),
                        ),
                        Text(
                          "forget Password?".tr(),
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    AppButton(
                      text: "login".tr(),
                      onPressed: () {
                        cubit.login();
                      },
                    ),
                    SizedBox(height: 10),

                    Row(
                      mainAxisAlignment: .center,
                      children: [
                        Text("don't have an account? ".tr()),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (context) => Register(),
                              ),
                            );
                          },
                          child: Text(
                            "sign up".tr(),
                            style: TextStyle(
                              fontWeight: FontWeight(700),
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.fillFormField,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: IconButton(
                        onPressed: () {
                          if (context.locale.languageCode == 'en') {
                            context.setLocale(Locale('ar'));
                          } else {
                            context.setLocale(Locale('en'));
                          }
                        },
                        icon: Icon(
                          Icons.g_translate,
                          size: 30,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
