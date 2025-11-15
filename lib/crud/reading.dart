import 'package:abhishek/crud/crudopration.dart';
import 'package:abhishek/crud/delete.dart';
import 'package:abhishek/crud/update.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Reading extends StatefulWidget {
   Reading({super.key,
   required this.namecontroller,
  required this.agecontroller,
  required this.addressscontroller,
  
  });
   TextEditingController namecontroller;
  TextEditingController agecontroller;
  TextEditingController addressscontroller;
  

  @override
  State<Reading> createState() => _ReadingState();
}

class _ReadingState extends State<Reading> {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder(
        stream: Crudopration().Reading(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            // 🔹 Loading state
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            // 🔹 Error state
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            // 🔹 No data state
            return const Center(child: Text("No data found"));
          }

          // 🔹 Data available
          List Data = snapshot.data!.docs;
          return ListView.builder(
            itemCount: Data.length,
            itemBuilder: (context, index) {
              DocumentSnapshot eachdocs = Data[index];
              String id = eachdocs.id;
              Map<String, dynamic> map =
                  eachdocs.data() as Map<String, dynamic>;

              String name = map['Name'];
              String age = map['Age'];
              String address = map['Address'];

              return Card(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Text(name),
                      Text(age),
                      Text(address),
                      
                    ],
                  ),
                  Update(namecontroller: widget.namecontroller,
                   agecontroller: widget.agecontroller,
                    addressscontroller: widget.addressscontroller, 
                    id: id
                    ),
                 
                    Delete(id: id,)
                ],
              ),
              );
            },
          );
        },
      ),
    );
  }
}
