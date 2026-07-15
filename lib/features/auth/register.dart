import 'package:easy_localization/easy_localization.dart';
import 'package:untitled4/features/auth/login/login.dart';
import 'package:untitled4/helpers/app_button.dart';
import 'package:untitled4/helpers/app_form_field.dart';
import 'package:untitled4/helpers/app_password_field.dart';
import 'package:flutter/material.dart';

import '../../helpers/app_colors.dart';

class Register extends StatelessWidget {
  const Register({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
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
                  borderRadius: BorderRadius.circular(20),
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
              SizedBox(height: 20),
              Text(
                "email".tr(),
                style: TextStyle(fontSize: 20, fontWeight: FontWeight(500)),
              ),
              SizedBox(height: 5),
              AppFormField(
                hintText: "user@gmail.com",
                controller: TextEditingController(),
              ),
              SizedBox(height: 10),
              Text(
                "password".tr(),
                style: TextStyle(fontSize: 20, fontWeight: FontWeight(500)),
              ),
              SizedBox(height: 5),
              AppPasswordField(
                hintText: "*********",
                controller: TextEditingController(),
              ),
              SizedBox(height: 10),
              Text(
                "confirm password".tr(),
                style: TextStyle(fontSize: 20, fontWeight: FontWeight(500)),
              ),
              SizedBox(height: 5),
              AppPasswordField(
                hintText: "*********",
                controller: TextEditingController(),
              ),
              SizedBox(height: 50),
              AppButton(
                text: "create account".tr(),
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => Login()),
                  );
                },
              ),
              SizedBox(height: 50),
              Row(
                mainAxisAlignment: .center,
                children: [
                  Text("already have an account? ".tr()),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (context) => Login()),
                      );
                    },
                    child: Text(
                      "log in".tr(),
                      style: TextStyle(
                        fontWeight: FontWeight(700),
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}
