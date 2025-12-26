import 'dart:async';

import 'package:flutter/material.dart';
import 'package:jayblinkit/domain/constants/appcolors.dart';
import 'package:jayblinkit/repository/screens/login/loginscreen.dart';
import 'package:jayblinkit/repository/widgets/uihelper.dart';

class Splashscreen extends StatefulWidget {
  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), (){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Loginscreen()));
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.scaffoldbackground,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          Uihelper.CustomImage(img: "image 1.png"),
        ],),
      ),
    );
  }
}