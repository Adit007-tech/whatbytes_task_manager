import 'dart:math';

import 'package:flutter/material.dart';
import 'package:whatbytes_task_manager/screen/task_screen.dart';

class home_screen extends StatefulWidget{
  @override
  State<home_screen> createState() => _home_screenState();
}

class _home_screenState extends State<home_screen> {

  final List<int> testing = [1,2,3,7,4,4];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        child: Column(
          children: [
            // Custom App Bar
            Container(
              height: 170,
              width: double.infinity,
              color: Colors.blueAccent[200],
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(padding: EdgeInsets.only(top: 20)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(onPressed: (){}, icon: Icon(Icons.menu,color: Colors.white,size: 40,)),
                      Container(
                        height: 35,
                        width: 250,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Colors.grey[100],
                        ),
                          child: Row(
                            children: [
                              Padding(padding: EdgeInsets.only(left: 10)),
                              Icon(Icons.search,color: Colors.grey[400],size: 30),
                              Text("Search",style: TextStyle(color: Colors.grey[400],fontSize: 20),)
                            ],
                          ),
                      ),
                      IconButton(onPressed: (){}, icon: Icon(Icons.logout,color: Colors.white,size: 40,)),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 30),
                    child: Column(
                      children: [
                        Text("Today 8 Aug",style: TextStyle(color: Colors.white,fontWeight: FontWeight.w400,fontSize: 15),),
                        Text("My Tasks",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 20),)
                      ],
                    ),
                  )
                ],
              ),
            ),

            // Task List
             Expanded(
                child: testing.isNotEmpty

                // Task is Not Empty
                  ? ListView.builder(
                    itemCount: testing.length,
                    scrollDirection: Axis.vertical,
                    itemBuilder: (context,index){
                      return SingleChildScrollView(
                        child: Dismissible(
                        direction: DismissDirection.horizontal,
                        onDismissed: (_){
                          // We will remove the task from Database
                        },
                        background: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.delete_outline,color: Colors.blueGrey,),
                            Text("This Task is deleted",style: TextStyle(color: Colors.blueGrey,fontWeight: FontWeight.bold),)
                          ],
                        ),
                        key: Key(index.toString()),
                        child: GestureDetector(
                          onTap: (){
                            // Navigate to Add Task or Detail Task Preview
                          },
                          child: AnimatedContainer(
                            margin: EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 16,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: Colors.blue[100],
                            ),
                              duration: Duration(milliseconds: 600),
                              child: ListTile(
                                leading: GestureDetector(
                                  onTap: (){
                                    // check or uncheck task
                                  },
                                  child: AnimatedContainer(
                                      duration: Duration(milliseconds: 600),
                                    decoration: BoxDecoration(
                                      color: Colors.blueAccent,
                                      shape: BoxShape.circle,
                                      border: Border.all(color: Colors.white,width: .8)
                                    ),child: Icon(Icons.check,color: Colors.white,size: 20,),
                                  ),
                                ),
                                title: Padding(
                                  padding: const EdgeInsets.only(top: 3,bottom: 5),
                                  child: Text("Task",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20
                                      // decoration: TextDecoration.lineThrough
                                    )
                                  ),
                                ),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Task Description",style: TextStyle(color: Colors.grey),),
                                    // Data of Task
                                    Align(
                                      alignment: Alignment.centerRight,
                                      child: Padding(
                                        padding: const EdgeInsets.only(top: 10,bottom: 10),
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text("Date",style: TextStyle(color: Colors.grey[800],fontSize: 14)),
                                            Text("Sub Date",style: TextStyle(color: Colors.grey[800],fontSize: 14)),
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),

                              ),
                          ),
                        ),
                                            ),
                      );
                      }
                    )
                  // Task is  Empty
                  : Column(
                    children: [
                      // show animation if task is empty
                    ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: GestureDetector(
        onTap: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=> task_screen()));
        },
        child: Material(
          borderRadius: BorderRadius.circular(15),
          elevation: 10,
          child: Container(
            height: 60,
            width: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Colors.blueAccent[200],
            ),
            child: Center(child: Text("Add Task",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),)),
          ),
        ),
      )
    );
  }
}