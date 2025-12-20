import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseFireftoreServices {
  FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

  CollectionReference getCollectionRefrence(String collectionPath) {
    return _firebaseFirestore.collection(collectionPath);
  }

  final User = FirebaseFirestore.instance.collection("users");

  // create, read, update, delete

  Future<void> addUser(String name, String email) {
    return User.add({"name": name, "email": email});
  }

  Future<void> deleteUserData(String id) {
    return User.doc(id).delete();
  }
}
