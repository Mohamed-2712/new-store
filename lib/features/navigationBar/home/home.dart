import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled4/features/navigationBar/home/human/human.dart';
import 'package:untitled4/features/navigationBar/home/human/human_cubit.dart';
import 'package:untitled4/features/navigationBar/home/products/product_cubit.dart';
import 'package:untitled4/features/navigationBar/home/products/products.dart';

import '../../../helpers/app_colors.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
  providers: [
    BlocProvider(
      create: (context) => HumanCubit()..getHuman(),
),
    BlocProvider(
      create: (context) => HomeCubit()..getProducts(),
    ),
  ],
  child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Padding(padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
            child: Column(
              children: [
                SizedBox(height: 20,),
                Human(),
                SizedBox(height: 20,),
                TextFormField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: "search here".tr(),
                    hintStyle: TextStyle(color: Colors.grey),
                    filled: true,
                    fillColor: AppColors.fillFormField,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(color: AppColors.fillFormField),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(color: AppColors.primaryColor),
                    ),
                  ),
                ),
                SizedBox(height: 20,),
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
                SizedBox(height: 5,),
                Row(mainAxisAlignment: .center,
                  children: [
                    Icon(Icons.circle,color: Colors.grey,size: 15,),
                    Icon(Icons.circle,color: AppColors.primaryColor,size: 15,),
                    Icon(Icons.circle,color: Colors.grey,size: 15,),
                    Icon(Icons.circle,color: Colors.grey,size: 15,),
                  ],
                ),
                SizedBox(height: 20,),
                Row(mainAxisAlignment: .spaceBetween,
                  children: [
                  Text("Featured".tr(),style: TextStyle(color: Colors.black,fontSize: 17,fontWeight: FontWeight(700)),),
                  Text("see all".tr(),style: TextStyle(color: AppColors.primaryColor),),
                ],),
                SizedBox(height: 20,),
                Products(),
                SizedBox(height: 20,),
                Row(mainAxisAlignment: .spaceBetween,
                  children: [
                    Text("most popular".tr(),style: TextStyle(color: Colors.black,fontSize: 17,fontWeight: FontWeight(700)),),
                    Text("see all".tr(),style: TextStyle(color: AppColors.primaryColor),),
                  ],
                ),
                SizedBox(height: 20,),
                Products(),
              ],
            ),
          ),
        ),
      ),
);
  }
}
