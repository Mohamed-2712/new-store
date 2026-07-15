import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:untitled4/features/auth/login/login.dart';
import 'package:untitled4/features/navigationBar/home/home.dart';

import '../../cache_helper.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 3),()async{
      CacheHelper.getToken().then((value){
        if(value!=null){
          Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context)=> Home()));
        } else{
          Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context)=> Login()));
        }
      });
    });
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Lottie.asset("assets/ani/Shopping bag.json",),
      ),

    );
  }
}
