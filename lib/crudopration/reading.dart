import 'package:apple/crudopration/crudtutorial.dart';
import 'package:apple/crudopration/delete.dart';
import 'package:apple/crudopration/update.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // ✅ Added

class Reading extends StatefulWidget {
  Reading({
    super.key,
    required this.namecontroller,
    required this.agecontroller,
    required this.addresscontroller,
  });

  TextEditingController namecontroller;
  TextEditingController agecontroller;
  TextEditingController addresscontroller;

  @override
  State<Reading> createState() => _ReadingState();
}

class _ReadingState extends State<Reading> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("All Records"),
        centerTitle: true,
        backgroundColor: Colors.redAccent,
      ),
      body: StreamBuilder(
        stream: Crudtutorial().Reading(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            List<DocumentSnapshot> data = snapshot.data!.docs;

            return ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                DocumentSnapshot eachDoc = data[index];
                String id = eachDoc.id;
                Map<String, dynamic> dataDoc =
                    eachDoc.data() as Map<String, dynamic>;

                String name = dataDoc['NameAttribute'] ?? '';
                String age = dataDoc['AgeAttribute'] ?? '';
                String address = dataDoc['AddressAttribute'] ?? '';

                return Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Card(
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)),
                    child: ListTile(
                      leading: const Icon(Icons.person,
                          color: Colors.blue, size: 35),
                      title: Text(
                        name,
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              const Icon(Icons.cake,
                                  size: 18, color: Colors.grey),
                              const SizedBox(width: 5),
                              Text(age),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              const Icon(Icons.home,
                                  size: 18, color: Colors.grey),
                              const SizedBox(width: 5),
                              Text(address),
                            ],
                          ),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Update(
                            namecontroller: widget.namecontroller,
                            agecontroller: widget.agecontroller,
                            addresscontroller: widget.addresscontroller,
                            id: id,
                          ),
                          const SizedBox(width: 8),
                          Delete(id: id),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          } else if (snapshot.hasError) {
            return const Center(child: Text("Error loading data"));
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
