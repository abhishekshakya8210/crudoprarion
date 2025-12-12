import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_database/ui/firebase_animated_list.dart';
import 'package:flutter/material.dart';

class Realreadingscreen extends StatefulWidget {
  const Realreadingscreen({super.key});

  @override
  State<Realreadingscreen> createState() => _RealreadingscreenState();
}

class _RealreadingscreenState extends State<Realreadingscreen> {
  final DatabaseRefe =  FirebaseDatabase.instance.ref('deffrence');
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      title: Text('Realtime Reading databade',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.white),),
      backgroundColor: Colors.purple,
    ),
      body: Center(child: Column(
        children: [
          SizedBox(
            height: 40,
          ),
           Expanded(
             child: FirebaseAnimatedList(query:DatabaseRefe ,
              itemBuilder: (context,snapshot,animation,index){
                return Card(
                  child: ListTile(
                  leading: CircleAvatar(backgroundColor: Colors.purple,child: Icon(Icons.person,color: Colors.white,),),
                  title: Text(snapshot.child('title').value.toString()),
                  trailing: Text(snapshot.child('id').value.toString()),
                  ),
                );
              }),
           )
        ],
      ),),
    );
  }
}