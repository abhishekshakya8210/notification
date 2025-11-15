import 'package:abhishek/crud/crudopration.dart';
import 'package:abhishek/crud/reading.dart';
import 'package:flutter/material.dart';

class Create extends StatefulWidget {
   Create({super.key,
  
  });
  

  @override
  State<Create> createState() => _CreateState();
}

class _CreateState extends State<Create> {
  TextEditingController namecontroller = TextEditingController();
  TextEditingController agecontroller = TextEditingController();
  TextEditingController addressscontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>Reading(
          namecontroller: namecontroller,
           agecontroller: agecontroller,
            addressscontroller: addressscontroller, 
            )));
      },child: Icon(Icons.add),),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(child: Column(
          children: [
            SizedBox(height: 70,),
            Text('Crud opration',style: TextStyle(fontSize: 25,fontWeight:
             FontWeight.bold,color: Colors.pink),),
             SizedBox(height: 25,),
        
             TextFormField(
              controller: namecontroller,
              decoration: InputDecoration(
                hintText: 'name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                )
              ),
             ),
              SizedBox(height: 15,),
        
             TextFormField(
              controller: agecontroller,
              decoration: InputDecoration(
                hintText: 'Age',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                )
              ),
             ),
              SizedBox(height: 15,),
        
             TextFormField(
              controller: addressscontroller,
              decoration: InputDecoration(
                hintText: 'Address',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                )
              ),
             ),
        
             SizedBox(height: 20,),
             ElevatedButton(onPressed: (){
              Crudopration().Create(
              namecontroller.text,
               agecontroller.text,
                addressscontroller.text
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('you data push on firebase'))
                );
             },
             style: ElevatedButton.styleFrom(fixedSize: Size(350, 50),backgroundColor: Colors.pink,
             shape: RoundedRectangleBorder(borderRadius: 
             BorderRadiusGeometry.circular(10))), 
             
             child: Text('submit',style: TextStyle(fontSize: 20,fontWeight:
             FontWeight.bold,color: Colors.white),))
        
        
          ],
        ),),
      ),
    );
  }
}