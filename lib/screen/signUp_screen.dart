import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:whatbytes_task_manager/screen/home_screen.dart';

import 'login_screen.dart';


class signUp_screen extends StatefulWidget{

  @override
  State<signUp_screen> createState() => _SignupPageState();
}

class _SignupPageState extends State<signUp_screen> {

  final _formKey = GlobalKey<FormState>();
  bool isLoading = false;

  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _name = TextEditingController();


  FirebaseFirestore _forestore = FirebaseFirestore.instance;


  // Firebase User Authentication or Registration

  Future<void> createUserWithEmailAndPassword() async {
    try {
      setState(() {
        isLoading = true;
      });
      final email = _email.text;
      final password = _password.text;

      if(email.isEmpty || password.isEmpty ){
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Please enter all the fields"))
        );
      }else if(!email.contains("@")){
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Please enter a valid Email Address"))
        );
      }
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: _email.text,
          password: _password.text
      );

      // add user info  to database
      // adduserdata(
      //   _name.text,
      //   _email.text,
      //   _password.text
      // );

      // store into firebase database
      // add user info to database
      // _forestore.collection("register_info").doc(FirebaseAuth.instance.currentUser!.uid).set({
      //   "uid": FirebaseAuth.instance.currentUser!.uid,
      //   "name": _name.text,
      //   "email": _email.text,
      //   "password": _password.text,
      // });

      setState(() {
        isLoading = false;
      });
      print("User Created");
      Navigator.push(context,(
          MaterialPageRoute(builder: (context)=> home_screen()))
      );
    } on FirebaseAuthException catch (e) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Firebase problem $e"))
      );
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Unable to Register User $e"))
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text("Welcome",style: TextStyle(
          fontWeight: FontWeight.bold,
        ),),
        backgroundColor: Colors.orange,
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: OverflowBar(
              overflowSpacing: 20,
              children: [
                Text("Register here",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.orangeAccent,
                  ),
                ),
                TextFormField(
                  controller: _name,
                  validator: (text){
                    if(text == null || text.isEmpty){
                      return "Name is Empty";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: "Name",
                  ),
                ),
                TextFormField(
                  controller: _email,
                  validator: (text){
                    if(text == null || text.isEmpty){
                      return "Email is Empty";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: "Email",
                  ),
                ),
                TextFormField(
                  controller: _password,
                  validator: (text){
                    if(text == null || text.isEmpty){
                      return "Pasword is Empty";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: "Password",
                  ),
                ),
                SizedBox(
                  width: double.infinity,
                  height: 45,
                  child: ElevatedButton(onPressed: (){
                    if(_formKey.currentState!.validate()) {
                      createUserWithEmailAndPassword();
                    }
                  }, child: isLoading
                      ? Center(child: CircularProgressIndicator(color: Colors.red,))
                      : Text("SignUP")),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // const Text("Don't have any account, "),q
                    // InkWell work same as GestureDetector
                    GestureDetector(
                        child: const Text("Don't have any account, SignUp",style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold
                        ),),
                        onTap: (){
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context)=> login_screen()));
                        })
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

// Function to add user info into firebase Database in form of Table with columns
// Future adduserdata(String name, String email, String password) async {
//   // add user info to database
//   await FirebaseFirestore.instance.collection("register_info").add({
//     "name": name,
//     "email": email,
//     "password": password,
//   });
//
// }
}