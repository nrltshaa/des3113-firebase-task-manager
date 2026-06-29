import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/task.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get the current user's task collection reference
  CollectionReference get _tasksCollection {
    String uid = FirebaseAuth.instance.currentUser!.uid;
    return _firestore.collection('users').doc(uid).collection('tasks');
  }

  // Create
  Future<void> addTask(String title, String description) async {
    await _tasksCollection.add({
      'title': title,
      'description': description,
      'createdAt': FieldValue.serverTimestamp(),
      'isDone': false, // <-- TAMBAH: default false
    });
  }

  // Read (stream of tasks)
  Stream<List<Task>> getTasks() {
    return _tasksCollection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Task.fromMap(doc.id, doc.data() as Map<String, dynamic>))
          .toList();
    });
  }

  // Update (title & description sahaja)
  Future<void> updateTask(String taskId, String newTitle, String newDescription) async {
    await _tasksCollection.doc(taskId).update({
      'title': newTitle,
      'description': newDescription,
    });
  }

  // Delete
  Future<void> deleteTask(String taskId) async {
    await _tasksCollection.doc(taskId).delete();
  }

  // Toggle status siap/belum siap (method dalam kelas)
  Future<void> toggleTaskStatus(String taskId, bool currentStatus) async {
    await _tasksCollection.doc(taskId).update({
      'isDone': !currentStatus,
    });
  }
}