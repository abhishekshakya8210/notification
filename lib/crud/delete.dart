import 'package:abhishek/crud/crudopration.dart';
import 'package:flutter/material.dart';

class Delete extends StatelessWidget {
   Delete({super.key,
  required this.id});
String id;
  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: (){
            Crudopration().Delete(id);
    }, icon:Icon(Icons.delete,color:Colors.red));
  }
}