import 'package:firebase/UIHelper.dart';
import 'package:firebase/main.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

class signUppage extends StatefulWidget {
  const signUppage({super.key});

  @override
  State<signUppage> createState() => _signUppageState();
}

class _signUppageState extends State<signUppage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  signUp(String email,String password)async{
    if(email==""&&password==""){
      uihelper.CustomAlertBox(context, "Enter Required Field!!!");
    }
    else{
      UserCredential?usercredential;
      try{
        usercredential=await FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: password).then((value){
          Navigator.push(context, MaterialPageRoute(builder: (context) => MyHomePage(title: "HomePage"),));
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
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text("SignUp"),
        centerTitle: true,
      ),
      body:
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          uihelper.CustomTextField(emailController,"Email",Icons.mail,false),
          uihelper.CustomTextField(passwordController,"Password", Icons.password, true),
          SizedBox(height: 30,),
          
          uihelper.CustomButtons((){
            signUp(emailController.text.toString(), passwordController.text.toString());
          }, "SignUp"),
          ],
      ),
    );
  }
}
