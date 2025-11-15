import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Crudopration {
  final CollectionReference obj = 
  FirebaseFirestore.instance.collection('shikari');





  //////////////push your code in firebase

    Future<void> Create(
      String name,
      String age,
      String address
    ){
      return obj.add({
        "Name": name,
        "Age":  age,
        "Address": address

      });


    }


    ///////////reading push your screen

Stream<QuerySnapshot>Reading(){
  return obj.snapshots();
}
////////////update/
    

    Future<void>Update(
         String name,
      String age,
      String address,
      String id
    ){
      return obj.doc(id).update({
        "id":id,
         "Name": name,
        "Age":  age,
        "Address": address
      });
    }
/////////////////detele opration/
///
///
///
    Future<void>Delete(String id){
      return obj.doc(id).delete();
    }

}