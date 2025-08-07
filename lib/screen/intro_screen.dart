import 'dart:async';

import 'package:flutter/material.dart';

import '../Authentication/wrapper.dart';
import 'login_screen.dart';


class intro_screen extends StatefulWidget{
  const intro_screen({super.key});

  @override
  State<intro_screen> createState() => _splashPageState();
}

class _splashPageState extends State<intro_screen> {

  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), (){
      Navigator.pushReplacement(
          context, MaterialPageRoute(
          builder: (context) => wrapper())
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("Intro Page",style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),)
          ],
        )
      ),
    );
  }
}