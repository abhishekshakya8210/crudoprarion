import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:apple/crudopration/reading.dart';


class Crudtutorial {
  final CollectionReference obj =
  FirebaseFirestore.instance.collection('boy');



  // this is the create logic

Future<void> Create(
  String name,
  String age,
  String address,
)async{
  await obj.add({
    "NameAttribute":name,
    "AgeAttribute":age,
    "AddressAttribute":address,

  });
}
//////Reading
 Stream<QuerySnapshot> Reading(){
  return obj.snapshots();
 }

//Update

Future<void> Update(
  String id,
  String name,
  String age,
  String address

){
  return obj.doc(id).update({
    "NameAttribute":name,
    "AgeAttribute":age,
    "AddressAttribute":address,

  });
}

//delete

Future<void>delete(String id){
  return obj.doc(id).delete();
}




}