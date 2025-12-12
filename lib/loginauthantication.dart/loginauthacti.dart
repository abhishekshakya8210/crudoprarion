import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Loginauthacti extends StatefulWidget {
  const Loginauthacti({super.key});

  @override
  State<Loginauthacti> createState() => _LoginauthactiState();
}

class _LoginauthactiState extends State<Loginauthacti> {
  TextEditingController emailcontorller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  final FirebaseAuth _auth  =  FirebaseAuth.instance;
  login(String email,String password)async{
    try{
       await _auth.createUserWithEmailAndPassword(email: email, password: password);
        ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: Colors.green,
                  content: Text('login successfully'))
              );
    }catch(e){
      print(e.toString());
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(child: Column(
          children: [
            SizedBox(height: 30,),
          TextFormField(
            controller: emailcontorller,
            decoration: InputDecoration(
              hintText: 'email'
            ),
          ),
           SizedBox(height: 20,),
          TextFormField(
            controller:passwordcontroller,
            decoration: InputDecoration(
              hintText: 'password'
            ),
          ),
           SizedBox(height: 20,),
             ElevatedButton(onPressed: (){
                // ignore: avoid_single_cascade_in_expression_statements
              login(emailcontorller.text, passwordcontroller.text);
               
              },
              style: ElevatedButton.styleFrom(fixedSize: Size(300, 50),backgroundColor: Colors.purple,shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(10)
              )),
               child: Text('Login',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.white),))
           
          ],
        ),),
      ),
    );
  }
}