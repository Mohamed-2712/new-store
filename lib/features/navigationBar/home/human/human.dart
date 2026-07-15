import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled4/features/navigationBar/home/human/human_cubit.dart';
import 'package:untitled4/helpers/app_colors.dart';

class Human extends StatefulWidget {
  const Human({super.key});

  @override
  State<Human> createState() => _HumanState();
}

class _HumanState extends State<Human> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HumanCubit, HumanState>(
      builder: (context, state) {
        if (state is HumanLoading) {
          return Center(child: CircularProgressIndicator());
        }
        if (state is HumanFailure) {
          return Center(child: Text(state.msg));
        }
        if (state is HumanSuccess) {
          return Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              SizedBox(
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(30),
                      child: Image.network(state.human[0].avatar, height: 50),
                    ),
                    SizedBox(width: 5),
                    Column(
                      children: [
                        Text("hello!".tr()),
                        Text(
                          state.human[0].name,
                          style: TextStyle(
                            fontWeight: FontWeight(700),
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Row(
                children: [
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
                        Icons.g_translate,size: 30,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                  SizedBox(width: 5,),
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.fillFormField,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Icon(Icons.notifications, color: Colors.grey),
                  ),
                ],
              ),
            ],
          );
        }
        return SizedBox();
      },
    );
  }
}
