import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class PhoneNumber extends StatefulWidget {
  const PhoneNumber({super.key});

  @override
  State<PhoneNumber> createState() => _PhoneNumberState();
}

class _PhoneNumberState extends State<PhoneNumber> {
  TextEditingController phonecontroller = TextEditingController();
  

 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(child: Column(children: [
          SizedBox(height: 90,),
                  TextFormField(
            controller: phonecontroller,
            decoration: InputDecoration(
        
              hintText: 'Phone',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              )
            ),
          ),
          
          SizedBox(height: 20,),
          ElevatedButton(onPressed: (){

                          },
          style: ElevatedButton.styleFrom(fixedSize: Size(350, 50),
          shape:RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10)) ,
          backgroundColor: Colors.blue),
           child: Text('send otp',style: TextStyle(fontSize: 20,color: Colors.white),))
        ],),),
      )
    );
  }
}