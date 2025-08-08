import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class task_screen extends StatefulWidget {
  const task_screen({super.key});

  @override
  State<task_screen> createState() => _task_screenState();
}

class _task_screenState extends State<task_screen> {

  final TextEditingController _taskTitleController = TextEditingController();
  final TextEditingController _taskDescriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      ),
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            children: [
              _topText(),
              SizedBox(
                width: double.infinity,
                height: 700,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 35.0),
                        child: Text("What are you Planing 💼",style: TextStyle(fontWeight: FontWeight.w400,fontSize: 15)),
                      ),
                  
                      // Task Title & Description
                      _taskTitle(taskTitleController: _taskTitleController),
                      SizedBox(height: 20,),
                      _taskTitle(
                          taskTitleController: _taskDescriptionController,
                          isDescription: true,
                      ),
                  
                      // Data Time Picker
                      DateTimeSelect(
                          onTap: (){
                            showDialog(
                                context: context,
                                builder: (_) => SizedBox(
                                child: TimePickerDialog(
                                  initialTime: TimeOfDay.now(),
                                ),
                              )
                            );
                          }, title: 'Time',
                      ),
                      Padding(padding: EdgeInsets.zero),
                      DateTimeSelect(
                        onTap: (){
                          showDialog(
                              context: context,
                              builder: (_) => SizedBox(
                                child: DatePickerDialog(firstDate: DateTime.now(), lastDate: DateTime.now().add(Duration(days: 365)),
                                ),
                              )
                          );
                        }, title: 'Date',
                      ),

                      // Bottom side Button
                      taskButton()
                    ],
                  ),
                )
              )
            ],
          ),
        ),
      )
    );
  }
}

class taskButton extends StatelessWidget {
  const taskButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20,left: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [

          // Delete button
          MaterialButton(
            onPressed: (){
              print("Delete");
            },
            minWidth: 150,
            height: 50,
            elevation: 20,
            color: Colors.red,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Icon(Icons.delete,color: Colors.white,),
                SizedBox(width: 10,),
                Text("DELETE",style: TextStyle(color: Colors.white),),
              ],
            ),
          ),

          // Add or Update button
          MaterialButton(
            onPressed: (){
              print("Add or Update");
            },
            minWidth: 150,
            height: 50,
            elevation: 20,
            color: Colors.blueGrey,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Icon(Icons.add_task,color: Colors.white,),
                SizedBox(width: 10,),
                Text("Add New Task",style: TextStyle(color: Colors.white),),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class DateTimeSelect extends StatelessWidget {
  const DateTimeSelect({
    super.key, required this.onTap, required this.title,
  });

  final VoidCallback onTap;
  final String title;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 50,
        margin: EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
              color: Colors.grey.shade500,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Text(title,style: TextStyle(color: Colors.grey.shade900)),
            ),
            Container(
                margin: EdgeInsets.only(right: 15),
                height: 35,
                width: 80,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(title,style: TextStyle(color: Colors.grey.shade900)),
                ),
              ),
          ],
        ),
      )
    );
  }
}

class _taskTitle extends StatelessWidget {
  const _taskTitle({
    super.key,
    required TextEditingController taskTitleController, this.isDescription = false,
  }) : _taskTitleController = taskTitleController;

  final TextEditingController _taskTitleController;
  final bool isDescription;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 20),
      child: ListTile(
        title: TextFormField(
          controller: _taskTitleController,
          maxLines: !isDescription ? 2 : 6,
          cursorHeight: !isDescription ? 50 : null,
          style: TextStyle(color: Colors.black),
          decoration: InputDecoration(
            labelStyle: TextStyle(color: Colors.grey,fontSize: 20),
            filled: true,
            fillColor: Colors.blueGrey[50],
            border: isDescription ? InputBorder.none : null,
            counter: Container(),
            labelText: isDescription ? "Task Description" : "Task Title",
            prefixIcon: isDescription
                ? Icon(Icons.bookmark_add,color
                : Colors.grey,) : null,
            // hintText: "Describe your Planing",
            hintStyle: TextStyle(color: Colors.blueGrey[100]),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.black),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.black),
            )
          ),
          onChanged: (value){},
          onFieldSubmitted: (value){},
        ),
      )
    );
  }
}

class _topText extends StatelessWidget {
  const _topText({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 100,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 70,
            child: Divider(
              thickness: 2,
            ),
          ),
          RichText(
              text: TextSpan(
                  text: "Add New Task",
                  style: TextStyle(fontSize: 40,fontWeight: FontWeight.w300,color: Colors.black),
              )
          ),
          SizedBox(
            width: 70,
            child: Divider(
              thickness: 2,
            ),
          )
        ],
      ),
    );
  }
}


