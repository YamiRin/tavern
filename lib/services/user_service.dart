import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:bcrypt/bcrypt.dart';

Future<void> createUser({
  required String username,
  required String name,
  required String role,
  required String password,
}) async {
  final hashed = BCrypt.hashpw(password, BCrypt.gensalt());

  await FirebaseFirestore.instance.collection('users').add({
    'username': username,
    'name': name,
    'role': role,
    'password_hash': hashed,
    'active': true,
    'created_at': FieldValue.serverTimestamp(),
    'last_login': null,
  });
}
