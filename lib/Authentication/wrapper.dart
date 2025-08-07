import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:whatbytes_task_manager/screen/home_screen.dart';

import '../screen/login_screen.dart';


class wrapper extends StatefulWidget{
  const wrapper({super.key});

  @override
  State<wrapper> createState() => _wrapperState();
}

class _wrapperState extends State<wrapper> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder(
          stream: FirebaseAuth.instance.authStateChanges(),
          builder: (context,snapshot){
            if(snapshot.hasData){
              return home_screen();
            }else{
              return login_screen();
            }
          }),
    );
  }
}