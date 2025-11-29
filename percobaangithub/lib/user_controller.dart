import 'package:cloud_firestore/cloud_firestore.dart';

class UserController {
  final CollectionReference users =
      FirebaseFirestore.instance.collection('users');

  // STREAM realtime data users
  Stream<QuerySnapshot> streamUsers() {
    return users.orderBy('createdAt', descending: true).snapshots();
  }

  // CREATE user
  Future<void> createUser(String name, String description) async {
    await users.add({
      'name': name,
      'description': description,
      'createdAt': DateTime.now(),
    });
  }

  // UPDATE user
  Future<void> updateUser(String id, String name, String description) async {
    await users.doc(id).update({
      'name': name,
      'description': description,
      'updatedAt': DateTime.now(),
    });
  }

  // DELETE user
  Future<void> deleteUser(String id) async {
    await users.doc(id).delete();
  }
}
