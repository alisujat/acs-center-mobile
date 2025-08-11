import 'package:blog_app/core/errors/exception.dart';
import 'package:blog_app/features/product/data/model/product.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:uuid/uuid.dart';

abstract interface class ProductRemoteDataSource {
  Future<String> addProduct(ProductModel product);
  Future<List<ProductModel>> fetchAllProduct(String category);
  Future<ProductModel?> fetchProductById(String productId);
  Future<String> updateProduct(ProductModel updatedProduct);
  Future<String> deleteProduct(String productId);
}

class ProductRemoteDataSourceImpl extends ProductRemoteDataSource {
  final FirebaseFirestore firebaseFirestore;
  final FirebaseAuth firebaseAuth;
  ProductRemoteDataSourceImpl(this.firebaseFirestore, this.firebaseAuth);
  @override
  Future<String> addProduct(ProductModel product) async {
    const uuid = Uuid();
    try {
      final statusInstance =
          firebaseFirestore.collection('products').doc(uuid.v4());
      final statusData = ProductModel(
        productId: uuid.v4(),
        userId: product.userId,
        description: product.description,
        category: product.category,
        createdAt: product.createdAt,
        productImages: product.productImages,
        title: product.title,
        price: product.price,
        discount: product.discount,
        isAvailable: product.stocks == '0' ? false : true,
        stocks: product.stocks,
        reviews: product.reviews,
        comments: product.comments,
      );
      await statusInstance.set(statusData.toMap());
      return 'User Status Successfully Added';
    } catch (error) {
      throw ServerException(error.toString());
    }
  }

  @override
  Future<String> deleteProduct(String productId) async {
    try {
      await firebaseFirestore.collection('products').doc(productId).delete();
      return 'User status deleted successfully';
    } catch (error) {
      throw ServerException(error.toString());
    }
  }

  @override
  Future<List<ProductModel>> fetchAllProduct(String category) async {
    try {
      Query query = FirebaseFirestore.instance.collection('products');

      if (category != '' && category.isNotEmpty) {
        query = query.where('category', isEqualTo: category);
      }

      query = query.orderBy('createdAt', descending: true);

      final querySnapshot = await query.get();

      //  querySnapshot.docs
      //     .map((doc) => ProductModel.fromJson(doc.data() as Map<String, dynamic>))
      //     .toList();

      // final querySnapshot = await firebaseFirestore
      //     .collection('products')
      //     .orderBy('createdAt', descending: true) // Optional: sort by time
      //     .get();

      return querySnapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return ProductModel(
          productId: data['productId'],
          userId: data['userId'],
          description: data['description'],
          category: data['category'],
          createdAt: data['createdAt'],
          productImages: List<String>.from(data['productImages'] ?? []),
          title: data['title'],
          price: data['price'],
          discount: data['discount'],
          isAvailable: data['isAvailable'],
          stocks: data['stocks'],
          reviews: data['reviews'],
          comments: data['comments'],
        );
      }).toList();
    } catch (e) {
      throw 'Error fetching all posts: $e';
    }
  }

  @override
  Future<ProductModel> fetchProductById(String productId) async {
    try {
      // final docSnapshot =
      //     await firebaseFirestore.collection('products').doc(productId).get();

      final docSnapshot = await FirebaseFirestore.instance
          .collection('products')
          .where('productId', isEqualTo: productId)
          .get();

      if (docSnapshot.docs.isNotEmpty) {
        return ProductModel(
          productId: docSnapshot.docs.first.data()['productId'],
          userId: docSnapshot.docs.first.data()?['userId'],
          description: docSnapshot.docs.first.data()?['description'],
          category: docSnapshot.docs.first.data()?['category'],
          createdAt: docSnapshot.docs.first.data()?['createdAt'],
          productImages: List<String>.from(
              docSnapshot.docs.first.data()?['productImages'] ?? []),
          title: docSnapshot.docs.first.data()?['title'],
          price: docSnapshot.docs.first.data()?['price'],
          discount: docSnapshot.docs.first.data()?['discount'],
          isAvailable: true,
          stocks: docSnapshot.docs.first.data()?['stocks'],
          reviews: docSnapshot.docs.first.data()?['reviews'],
          comments: docSnapshot.docs.first.data()?['comments'],
        );
      } else {
        throw ServerException('No user post found');
      }
    } catch (e) {
      throw ServerException('No user post found');
    }
  }

  @override
  Future<String> updateProduct(ProductModel updatedProduct) async {
    try {
      await firebaseFirestore
          .collection('products')
          .doc(updatedProduct.productId)
          .update(updatedProduct.toMap());
      return 'User status updated successfully';
    } catch (error) {
      throw ServerException(error.toString());
    }
  }
}
