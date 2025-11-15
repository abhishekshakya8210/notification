import 'package:abhishek/crud/crudopration.dart';
import 'package:flutter/material.dart';

class Update extends StatelessWidget {
  // String namecontroller;
  // String agecontroller;
  // String addressscontroller;
   Update({super.key,
  required this.namecontroller,
  required this.agecontroller,
  required this.addressscontroller,
  required this.id
  });

  TextEditingController namecontroller;
  TextEditingController agecontroller;
  TextEditingController addressscontroller;
  String id;
  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: (){
      showDialog(context: context, builder: (context){
        return Dialog(
          child: Column(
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
              Crudopration().Update(
                namecontroller.text,
                 agecontroller.text,
                  addressscontroller.text, 
                  id
                  );
              
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('you data Update'))
                );
             },
             style: ElevatedButton.styleFrom(fixedSize: Size(350, 50),backgroundColor: Colors.pink,
             shape: RoundedRectangleBorder(borderRadius: 
             BorderRadiusGeometry.circular(10))), 
             
             child: Text('Update',style: TextStyle(fontSize: 20,fontWeight:
             FontWeight.bold,color: Colors.white),))
        
        
  
                ],
          ),
        );
      });
      
    }, icon: Icon(Icons.edit));
  }
}