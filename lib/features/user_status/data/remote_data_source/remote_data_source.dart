import 'package:blog_app/core/errors/exception.dart';
import 'package:blog_app/features/user_status/data/model/status.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract interface class UserStatusRemoteDataSource {
  Future<String> addStatus(UserUploadModel status);
  Future<List<UserUploadModel>> fetchAllStatus();
  Future<UserUploadModel?> fetchStatusById(String statusId);
  Future<String> updateStatus(UserUploadModel updatedStatus);
  Future<String> deleteStatus(String statusId);
}

class UserStatusRemoteDataSourceImpl extends UserStatusRemoteDataSource {
  final FirebaseFirestore firebaseFirestore;
  final FirebaseAuth firebaseAuth;
  UserStatusRemoteDataSourceImpl(this.firebaseFirestore, this.firebaseAuth);
  @override
  Future<String> addStatus(UserUploadModel status) async {
    try {
      final currentUser = firebaseAuth.currentUser?.uid;
      final statusInstance =
          firebaseFirestore.collection('user_status').doc(status.statusId);
      final statusData = UserUploadModel(
          statusId: status.statusId,
          userId: currentUser ?? '',
          fileUrl: status.fileUrl,
          caption: status.caption,
          createdAt: status.createdAt,
          statusSeenBy: status.statusSeenBy,
          userName: status.userName,
          isPublic: status.isPublic,
          likeCount: status.likeCount,
          commentCount: status.commentCount);
      await statusInstance.set(statusData.toMap());
      return 'User Status Successfully Added';
    } catch (error) {
      throw ServerException(error.toString());
    }
  }

  @override
  Future<String> deleteStatus(String statusId) async {
    try {
      await firebaseFirestore.collection('user_status').doc(statusId).delete();
      return 'User status deleted successfully';
    } catch (error) {
      throw ServerException(error.toString());
    }
  }

  @override
  Future<List<UserUploadModel>> fetchAllStatus() async {
    try {
      final querySnapshot = await firebaseFirestore
          .collection('user_status')
          .orderBy('createdAt', descending: true) // Optional: sort by time
          .get();

      return querySnapshot.docs
          .map((doc) => UserUploadModel(
                statusId: doc.data()['statusId'] ?? doc.id,
                userId: doc.data()['userId'],
                fileUrl: doc.data()['fileUrl'],
                caption: doc.data()['caption'],
                createdAt: doc.data()['createdAt'],
                statusSeenBy:
                    List<String>.from(doc.data()['statusSeenBy'] ?? []),
                userName: doc.data()['userName'],
                isPublic: doc.data()['isPublic'],
                likeCount: doc.data()['likeCount'],
                commentCount: doc.data()['commentCount'],
              ))
          .toList();
    } catch (e) {
      throw 'Error fetching all posts: $e';
    }
  }

  @override
  Future<UserUploadModel> fetchStatusById(String statusId) async {
    try {
      final docSnapshot =
          await firebaseFirestore.collection('user_status').doc(statusId).get();

      if (docSnapshot.exists) {
        return UserUploadModel(
          statusId: docSnapshot.data()?['statusId'],
          userId: docSnapshot.data()?['userId'],
          fileUrl: docSnapshot.data()?['fileUrl'],
          caption: docSnapshot.data()?['caption'],
          createdAt: docSnapshot.data()?['createdAt'],
          statusSeenBy:  List<String>.from(docSnapshot.data()?['statusSeenBy'] ?? []),
          userName: docSnapshot.data()?['userName'],
          isPublic: docSnapshot.data()?['isPublic'],
          likeCount: docSnapshot.data()?['likeCount'],
          commentCount: docSnapshot.data()?['commentCount'],
        );
      } else {
        throw ServerException('No user post found');
      }
    } catch (e) {
      throw ServerException('No user post found');
    }
  }

  @override
  Future<String> updateStatus( UserUploadModel updatedStatus) async {
    try {
      await firebaseFirestore
          .collection('user_status')
          .doc(updatedStatus.statusId)
          .update(updatedStatus.toMap());
      return 'User status updated successfully';
    } catch (error) {
      throw ServerException(error.toString());
    }
  }
}
