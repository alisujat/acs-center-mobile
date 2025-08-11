import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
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
  final int? loginCount;


  UserModel({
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
    this.loginCount
  });

  /// Convert from Firestore Document to Dart Object
  factory UserModel.fromMap(Map<String, dynamic> map, String uid) {
    return UserModel(
      uid: uid,
      email: map['email'] ?? '',
      name: map['name'] ?? '',
      phone: map['phone'] ?? '',
      profile: map['profile'],
      isActive: map['isActive'] ?? true,
      role: map['role'] ?? 'user',
      about: map['about'],
      loginCount:map['loginCount'],
      createdAt: map['createdAt'],
      lastLoginAt: map['lastLoginAt'],
    );
  }

  /// Convert from Dart Object to Firestore Map
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'name': name,
      'phone': phone,
      'profile': profile,
      'isActive': isActive,
      'role': role,
      'about': about,
      'createdAt': createdAt ?? FieldValue.serverTimestamp(),
      'lastLoginAt': FieldValue.serverTimestamp(),
      'loginCount': loginCount,
    };
  }
}
