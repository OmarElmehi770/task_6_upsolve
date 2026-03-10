import 'package:flutter/material.dart';
import 'package:task_6_upsolve/welcome_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text(
          "Home",
          style: TextStyle(color: Colors.white, fontWeight: .bold),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          spacing: 20,
          children: [
            Icon(Icons.waving_hand, color: Colors.amber, size: 100),
            Text("You are in!", style: TextStyle(fontSize: 24)),
            TextButton.icon(
              onPressed: () {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => WelcomeScreen()),
                  (route) => false,
                );
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.red
              ),
              label: Text("log out",style: TextStyle(color: Colors.deepPurple),),
              icon: Icon(Icons.output_outlined,color: Colors.deepPurple,),
            ),
          ],
        ),
      ),
    );
  }
}
