import 'package:cloud_firestore/cloud_firestore.dart';

class UserUploadModel {
  final String? statusId;
  final String userId;
  final String? fileUrl;
  final String? caption;
  final Timestamp? createdAt;
  final List<String>? statusSeenBy;
  final String? userName;
  final bool? isPublic;
  final int? likeCount;
  final int? commentCount;

  UserUploadModel({
    this.statusId,
    required this.userId,
    this.fileUrl,
    this.caption,
    this.createdAt,
    this.statusSeenBy,
    this.userName,
    this.isPublic,
    this.likeCount,
    this.commentCount,
  });

  factory UserUploadModel.fromMap(Map<String, dynamic> data) {
    return UserUploadModel(
      statusId: data['statusId'] ?? '',
      userId: data['userId'] ?? '',
      fileUrl: data['fileUrl'],
      caption: data['caption'],
      createdAt: data['createdAt'],
      statusSeenBy: data['statusSeenBy'] != null
          ? List<String>.from(data['statusSeenBy'])
          : null,
      userName: data['userName'],
      isPublic: data['isPublic'],
      likeCount: data['likeCount'],
      commentCount: data['commentCount'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'statusId': statusId,
      'userId': userId,
      if (fileUrl != null) 'fileUrl': fileUrl,
      if (caption != null) 'caption': caption,
      if (createdAt != null) 'createdAt': createdAt,
      if (statusSeenBy != null) 'statusSeenBy': statusSeenBy,
      if (userName != null) 'userName': userName,
      if (isPublic != null) 'isPublic': isPublic,
      if (likeCount != null) 'likeCount': likeCount,
      if (commentCount != null) 'commentCount': commentCount,
    };
  }
}
