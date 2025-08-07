import 'package:flutter/material.dart';

class home_screen extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Tasks",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blueAccent[200],
        centerTitle: true,
      ),
      body: Center(
        child: Text("Tasks"),
      ),
      floatingActionButton: Material(
        borderRadius: BorderRadius.circular(15),
        child: Container(
          height: 60,
          width: 60,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: Colors.blueAccent[200],
          ),
        ),
      )
    );
  }

}