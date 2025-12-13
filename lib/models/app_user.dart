import 'package:cloud_firestore/cloud_firestore.dart';

class AppUser {
  final String id;
  final String username;
  final String role;
  final bool isActive;

  AppUser({
    required this.id,
    required this.username,
    required this.role,
    required this.isActive,
  });

  factory AppUser.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return AppUser(
      id: doc.id,
      username: data['username'],
      role: data['role'],
      isActive: data['isActive'] ?? true,
    );
  }
}