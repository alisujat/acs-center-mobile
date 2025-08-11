import 'dart:convert';

import 'package:blog_app/core/errors/exception.dart';
import 'package:blog_app/core/utils/shared_prefrences.dart';
import 'package:blog_app/features/address/data/modal/address.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract interface class AddressRemoteSource {
  Future<String> addAddress({required Address address});
  Future<String> removeAddress({required Address address});
  Future<String> updateAddress({required Address address});
  Future<String> readAddress({required Address address});
  Future<List<Address>> readAlladdress();
}

class AddressRemoteDataSourceImpl extends AddressRemoteSource {
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firebaseFirestore;
  AddressRemoteDataSourceImpl(
      {required this.firebaseAuth, required this.firebaseFirestore});
  @override
  Future<String> addAddress({required Address address}) async {
    try {
      await firebaseFirestore
          .collection('address')
          .doc(SharedPrefs.getUserId())
          .set(address.toJson());
      return 'Address Added Successfully';
    } catch (error) {
      return error.toString();
    }
  }

  @override
  Future<String> readAddress({required Address address}) {
    // TODO: implement readAddress
    throw UnimplementedError();
  }

  @override
  Future<List<Address>> readAlladdress() async {
    print('userId::::::: ${SharedPrefs.getUserId()}');
    try {
      Query query = FirebaseFirestore.instance.collection('address');

      query.where('userId', isEqualTo: SharedPrefs.getUserId());

      query.orderBy('createdAt', descending: true);

      final querySnapshot = await query.get();

      final res = querySnapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return Address.fromJson(data);
      });

      return res.toList();
    } catch (error) {
      throw ServerException(error.toString());
    }
  }

  @override
  Future<String> removeAddress({required Address address}) {
    // TODO: implement removeAddress
    throw UnimplementedError();
  }

  @override
  Future<String> updateAddress({required Address address}) {
    // TODO: implement updateAddress
    throw UnimplementedError();
  }
}
