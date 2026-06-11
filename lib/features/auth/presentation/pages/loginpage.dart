import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return 
    GestureDetector(
      onHorizontalDragEnd: (details) {
        if(details.primaryVelocity != null && details.primaryVelocity! >300){
          Navigator.pop(context);
        }
      },
       child: Scaffold(
      appBar: AppBar(
        backgroundColor: null,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [ 
        Text("Login Page"),
  ]),)
    )
    );
   
  }
  }
