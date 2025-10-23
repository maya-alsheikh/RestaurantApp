import 'package:flutter/material.dart';
import 'package:fullstackapp/pages/login_page.dart';


class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.grey[300],
      floatingActionButton: FloatingActionButton(
        onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (context) => LoginPage()));},
        backgroundColor: Colors.grey[300]
        ,child: Text('Login' , style: TextStyle(color: Colors.black),)),
      body: Center(
        child: Container(
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade600,
                offset: Offset(10, 5),
                blurRadius: 15
              ),
              BoxShadow(
                color: Colors.white,
                offset: Offset(-10, -10),
                blurRadius: 25
              )
            ]
            
          ),
          child: Padding(
            padding: const EdgeInsets.all(50),
            child: Text('Welcome',style: TextStyle(fontSize: 30),),
          ),
        ),
      ),
    );
  }
}