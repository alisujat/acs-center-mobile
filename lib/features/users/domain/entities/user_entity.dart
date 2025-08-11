

import 'package:cloud_firestore/cloud_firestore.dart';

class UserEntity {
  final String uid;
  final String email;
  final String name;
  final String phone;
  final String? profile;
  final bool isActive;
  final String role;
  final String? about;
  final Timestamp? createdAt;
  final Timestamp? lastLoginAt;

  UserEntity({
    required this.uid,
    required this.email,
    required this.name,
    required this.phone,
    this.profile,
    required this.isActive,
    required this.role,
    this.about,
    this.createdAt,
    this.lastLoginAt,
  });
}
