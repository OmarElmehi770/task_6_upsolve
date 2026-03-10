import 'package:flutter/material.dart';
import 'package:task_6_upsolve/signup_screen.dart';

import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isVisable = false ;
  final GlobalKey <FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              spacing: 20,
              crossAxisAlignment: .start,
              children: [
                Text(
                  "Welcome!",
                  style: TextStyle(fontSize: 32, fontWeight: .bold),
                ),
                Text(
                  "Sign in to continue",
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
                TextFormField(
                  controller: emailController,
                  validator: (value) =>
                      value!.isValidEmail() ? null: "enter valid email",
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
                Align(
                  alignment: .centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      "Forget Password?",
                      style: TextStyle(fontSize: 16, fontWeight: .bold),
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => HomeScreen(),));
                    }
                  },
                  child: Text(
                    "Login",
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
                  children: [
                    Expanded(
                      child: Divider(
                        thickness: 2,
                        endIndent: 15,
                      ),
                    ),
                    Text("OR Social media login"),
                    Expanded(
                      child: Divider(
                        indent: 15,
                        thickness: 2,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: .center,
                  spacing: 20,
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundColor: Colors.grey,
                      child: CircleAvatar(
                        radius: 30,
                        child: Icon(Icons.g_mobiledata,size: 35,color: Colors.red,),
                        backgroundColor: Colors.white,
                      ),
                    ),CircleAvatar(
                      radius: 32,
                      backgroundColor: Colors.grey,
                      child: CircleAvatar(
                        radius: 30,
                        child: Icon(Icons.facebook,size: 35,color: Colors.blue,),
                        backgroundColor: Colors.white,
                      ),
                    ),CircleAvatar(
                      radius: 32,
                      backgroundColor: Colors.grey,
                      child: CircleAvatar(
                        radius: 30,
                        child: Icon(Icons.apple,size: 35,color: Colors.black,),
                        backgroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: .center,
                  children: [
                    Text("Don't have an account?"),
                    TextButton(onPressed: (){
                      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_)=>SignupScreen()));
                    }, child: Text("Sign up")),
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


extension EmailValidator on String {
  bool isValidEmail() {
    return RegExp(
        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$')
        .hasMatch(this);
  }
}