import 'package:firebase/UIHelper.dart';
import 'package:firebase/forgotpassword.dart';
import 'package:firebase/main.dart';
import 'package:firebase/signupPage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();

  login(String email,String password) async {
    if(email=="" && password==""){
      return uihelper.CustomAlertBox(context, "Enter Required Fields");
    }
    else{
      UserCredential?usercredential;
      try{
        usercredential=await FirebaseAuth.instance.signInWithEmailAndPassword(email: email, password: password).then((value){
          Navigator.push(context,MaterialPageRoute(builder: (context) =>MyHomePage(title: "HOMEPAGE"),));
        });
      }
      on FirebaseAuthException catch(ex){
        return uihelper.CustomAlertBox(context, ex.code.toString());
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple.shade50,
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text("LoginPage"),
        centerTitle: true,
      ),
      body:
      Column(

        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          uihelper.CustomTextField(emailcontroller, "Email", Icons.mail, false),
          uihelper.CustomTextField(passwordcontroller, "PassWord", Icons.password_outlined, true),
          SizedBox(height: 20,),
          uihelper.CustomButtons((){
            login(emailcontroller.text.toString(), passwordcontroller.text.toString());
          }, "LogIn"),
          SizedBox(height: 10,),
          TextButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) =>ForgotPassword(),));
          }, child: Text("Forgot Password?")),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Don't have Account?",style: TextStyle(fontSize: 20,),),
              TextButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder:(context)=>signUppage()));
              }, child:Text("SignUp",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500,color: Colors.redAccent),))
            ],
          )

        ],



      ),
    );
  }
}
