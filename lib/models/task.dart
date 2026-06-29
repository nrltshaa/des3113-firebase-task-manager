import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Task {
  String id;
  String title;
  String description;
  DateTime createdAt;
  bool isDone;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    this.isDone = false, 
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'createdAt': createdAt,
      'isDone': isDone,
      'userId': FirebaseAuth.instance.currentUser!.uid,
    };
  }

  factory Task.fromMap(String id, Map<String, dynamic> map) {
    return Task(
      id: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      createdAt: (map['createdAt'] as Timestamp).toDate(),
      isDone: map['isDone'] ?? false, // <-- TAMBAH
    );
  }
}