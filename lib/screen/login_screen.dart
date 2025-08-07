import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:whatbytes_task_manager/screen/signUp_screen.dart';

import 'home_screen.dart';


class login_screen extends StatefulWidget{
  @override
  State<login_screen> createState() => _login_screenState();
}

class _login_screenState extends State<login_screen> {

  final _formKey = GlobalKey<FormState>();
  bool isLoading = false;

  final  _email = TextEditingController();
  final  _password = TextEditingController();


  // Firebase Google SignIn Authentication
  Future<UserCredential> signInWithGoogle() async {
    // Trigger the authentication flow
    final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

    // Obtain the auth details from the request
    final GoogleSignInAuthentication? googleAuth = await googleUser?.authentication;

    // Create a new credential
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth?.accessToken,
      idToken: googleAuth?.idToken,
    );

    // Once signed in, return the UserCredential
    return await FirebaseAuth.instance.signInWithCredential(credential);
  }

  // Firebase user sign in Authentication
  Future signInWithEmailAndPassword() async {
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
            const SnackBar(content: Text("Please enter a valid Email and Password or Email is not Registerd"))
        );
      }
      await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: _email.text,
          password: _password.text
      );
      setState(() {
        isLoading = false;
      });
      print("User Logged In");
      Navigator.push(context,(
          MaterialPageRoute(builder: (context)=> home_screen()))
      );
    } on FirebaseAuthException catch (e) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message.toString()))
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
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Form(
                key: _formKey,
                child: OverflowBar(
                  alignment: MainAxisAlignment.center,
                  overflowSpacing: 20,
                  children: [
                    Text("Login here",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.orangeAccent,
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
                          signInWithEmailAndPassword();
                        }
                        // //   print("Email: ${_email.text}");
                        // //   print("Password: ${_password.text}");
                        // //   print("Validation is done");
                      }, child: isLoading
                          ? Center(child: CircularProgressIndicator(color: Colors.red,))
                          : Text("Login")),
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
                                  MaterialPageRoute(builder: (context)=> signUp_screen()));
                            })
                      ],
                    ),
                    SizedBox(
                      width: double.infinity,
                      height: 45,
                      child: ElevatedButton(
                          onPressed: (){
                            signInWithGoogle();
                            Navigator.push(context,(
                                MaterialPageRoute(builder: (context)=> home_screen()))
                            );
                          },
                          child: Text("Google Login")),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}