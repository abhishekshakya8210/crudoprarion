import 'package:apple/realtimedatabase/realreadingscreen.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class Realcreatingscreen extends StatefulWidget {
  const Realcreatingscreen({super.key});

  @override
  State<Realcreatingscreen> createState() => _RealcreatingscreenState();
}

class _RealcreatingscreenState extends State<Realcreatingscreen> {
  TextEditingController searchcontroller = TextEditingController();
  final DatabaseRefe =  FirebaseDatabase.instance.ref('deffrence');
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>Realreadingscreen()));
      },child: Icon(Icons.add),),
      appBar: AppBar(
      title: Text('Real time databade',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.white),),
      backgroundColor: Colors.purple,
    ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(child: Column(
          children: [
            SizedBox(height: 50,),

            TextFormField(
              controller: searchcontroller,
              maxLines: 4,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10)
                )
              ),
            ),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: (){
              // ignore: avoid_single_cascade_in_expression_statements
              DatabaseRefe..push().set({
                "id":"1283",
                "title":searchcontroller.text
              });
              searchcontroller.clear();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: Colors.green,
                  content: Text('data uploaded'))
              );
            },
            style: ElevatedButton.styleFrom(fixedSize: Size(300, 50),backgroundColor: Colors.purple,shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(10)
            )),
             child: Text('Upload',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.white),))
          ],
        ),),
      ),
    );
  }
}