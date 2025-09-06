import 'package:firebase/LoginPage.dart';
import 'package:firebase/main.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Checkuser extends StatefulWidget {
  const Checkuser({super.key});

  @override
  State<Checkuser> createState() => _CheckuserState();
}

class _CheckuserState extends State<Checkuser> {
  @override
  Widget build(BuildContext context) {
    return checkuser();
  }
  checkuser(){
    final user=FirebaseAuth.instance.currentUser;
    if(user!=null){
      return MyHomePage(title: "HomePage");
    }
    else{
      return Loginpage();
    }
  }
}
