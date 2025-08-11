import 'package:blog_app/core/errors/exception.dart';
import 'package:blog_app/features/users/data/model/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract interface class UsersRemoteDataSource {
  Future<UserModel> createUser(
      {required String name,
      required String email,
      required String phone,
      String profile,
      DateTime lastLoginAt,
      required bool isActive,
      required String role,
      String about,
      int? loginCount
      });
}

class UsersRemoteDataSourceImpl extends UsersRemoteDataSource {
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firebaseFirestore;
  UsersRemoteDataSourceImpl(this.firebaseAuth, this.firebaseFirestore);
  @override
  Future<UserModel> createUser(
      {required String name,
      required String email,
      required String phone,
      String? profile,
      DateTime? lastLoginAt,
      required bool isActive,
      required String role,
      String? about,
      int? loginCount
      }) async {
    try {
      final currentUser = firebaseAuth.currentUser;
      if (currentUser == null) throw ServerException("user deosn't exist");

      final userDoc =
          firebaseFirestore.collection('users').doc(currentUser.uid);

      final user = UserModel(
          uid: currentUser.uid,
          email: currentUser.email ?? '',
          name: name,
          phone: phone,
          isActive: isActive,
          role: role,
          createdAt: Timestamp.now(),
          lastLoginAt: Timestamp.now(),
          profile: profile,
          about: about);

      await userDoc.set(user.toMap(),
          SetOptions(merge: true)); // merge true prevents overwriting
      return user;
      
    } catch (error) {
      throw (error.toString());
    }

  }
}
