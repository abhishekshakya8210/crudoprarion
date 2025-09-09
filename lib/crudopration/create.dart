
import 'package:apple/crudopration/crudtutorial.dart';
import 'package:apple/crudopration/reading.dart';
import 'package:flutter/material.dart';

class Create extends StatefulWidget {
  const Create({super.key});

  @override
  State<Create> createState() => _CreateState();
}

class _CreateState extends State<Create> {
  TextEditingController namecontroller = TextEditingController();
  TextEditingController agecontroller = TextEditingController();
  TextEditingController addresscontroller = TextEditingController();

  
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          Navigator.push(context,
           MaterialPageRoute(builder: (context)=>
           Reading
           (
            namecontroller: namecontroller,
             agecontroller: agecontroller,
              addresscontroller: addresscontroller
              )));
        },
        child: Icon(Icons.add),),
      body: SingleChildScrollView(
        child: Center(child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              SizedBox(height: 80,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Crud',style: TextStyle(fontSize: 27,color: Colors.blue,fontWeight: FontWeight.bold),),
                  Text('Opration',style: TextStyle(fontSize: 27,color: Colors.red,fontWeight: FontWeight.bold),),
                ],
              ),
          
              SizedBox(height: 20,),
              TextFormField(
                controller: namecontroller,
                decoration: InputDecoration(
                  hintText: 'Name',
                  border:OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)
                  )
                ),
              ),
              SizedBox(height: 10,),
              TextFormField(
                controller: agecontroller,
                decoration: InputDecoration(
                  hintText: 'Age',
                  border:OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)
                  )
                ),
              ),
              SizedBox(height: 10,),
              TextFormField(
                controller: addresscontroller,
                decoration: InputDecoration(
                  hintText: 'Address',
                  border:OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)
                  )
                ),
              ),
              SizedBox(height: 20,),
              ElevatedButton(onPressed: (){
                Crudtutorial().Create(
                  namecontroller.text,
                   agecontroller.text,
                    addresscontroller.text
                    );
                          ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: Colors.green,
                        content: const Text(
                          'Your data has been Uploaded',
                          style: TextStyle(
                              fontSize: 15,
                              color: Colors.white,
                              fontWeight: FontWeight.bold),
                        ),
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    );
                    
              },
              style: ElevatedButton.styleFrom(fixedSize: Size(300, 50),
              backgroundColor: Colors.blue,
              elevation: 5,
              shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10))),
               child: Text('Login',
              style: TextStyle(fontSize: 25,color: Colors.red),))
            ],
          ),
        ),),
      ),
    );
  }
}