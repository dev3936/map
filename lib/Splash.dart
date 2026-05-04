import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:map/payment.dart';
import 'package:page_transition/page_transition.dart';

class Splash extends StatefulWidget{
  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {

  @override
  void initState() {
    super.initState();
   next();
  }
  @override

  Widget build(BuildContext context) {

    double h = MediaQuery.of(context).size.height;
    double w = MediaQuery.of(context).size.width;

  return Scaffold(
    body: Center(
      child: SizedBox(
          height: h*.5,
          width: w*.6,
          child: Image.asset("Images/splash.png")),
    ),
  );
  }

  void next() {

    Timer(
      Duration(seconds: 3),
          () {
        Navigator.pushReplacement(
          context,
          PageTransition(
        type: PageTransitionType.rightToLeft,
      child: Payment(),
            duration: Duration(milliseconds: 400),
          ),

        );

      },

    );

  }
}