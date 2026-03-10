import 'package:flutter/material.dart';
import 'package:task_6_upsolve/login_screen.dart';

import 'home_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isVisable = false ;
  final GlobalKey<FormState> _key = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white,),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key:_key ,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 20,
              children: [
                Text(
                  "Hi!",
                  style: TextStyle(fontSize: 32, fontWeight: .bold),
                ),
                Text(
                  "create new account",
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
                TextFormField(
                  controller: usernameController,
                  validator: (value) =>
                  value!.isEmpty ? "enter valid username" : value.length<3?"username can't be less than 3 characters":null,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                    fillColor: Colors.grey[100],
                    filled: true,
                    prefixIcon: Icon(Icons.email_outlined),
                    labelText: "username",
                  ),
                ),
                TextFormField(
                  controller: emailController,
                  validator: (value) =>
                  value!.isEmpty ? "enter valid email" : null,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                    fillColor: Colors.grey[100],
                    filled: true,
                    prefixIcon: Icon(Icons.email_outlined),
                    labelText: "email",
                  ),
                ),
                TextFormField(
                  controller: passwordController,
                  validator: (value) =>
                  value!.isEmpty ? "enter valid password" : null,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                    fillColor: Colors.grey[100],
                    filled: true,
                    prefixIcon: Icon(Icons.lock_outline),
                    labelText: "password",
                    suffixIcon: IconButton(onPressed: () {
                      isVisable = !isVisable;
                      setState(() {

                      });
                    }, icon: Icon(isVisable?Icons.visibility_off:Icons.visibility),),
                  ),
                  obscureText: isVisable,
                ),
                SizedBox(height: 20,),
                ElevatedButton(
                  onPressed: () {
                    if (_key.currentState!.validate()) {
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => HomeScreen(),));
                    }
                  },
                  child: Text(
                    "Sign Up",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: .bold,
                    ),
                  ),

                  style: ElevatedButton.styleFrom(
                    elevation: 5,
                    minimumSize: Size(double.infinity, 60),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    backgroundColor: Colors.deepPurple,
                  ),
                ),
                Row(
                  mainAxisAlignment: .center,
                  children: [
                    Text("Already have an account?"),
                    TextButton(onPressed: (){
                      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_)=>LoginScreen()));
                    }, child: Text("login")),
                  ],
                )

              ],
            ),
          ),
        ),
      ),
    );
  }
}
