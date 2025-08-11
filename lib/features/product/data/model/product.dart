import 'package:cloud_firestore/cloud_firestore.dart';

class ProductModel {
  final String? productId;
  final String userId;
  final String title;
  final String description;
  final String category;
  final List<String> productImages;
  final String price;
  final String discount;
  final String stocks;
  final bool isAvailable;
  final List<Map<String, dynamic>>? reviews;
  final List<Map<String, dynamic>>? comments;
  final Timestamp? createdAt;

  ProductModel({
    this.productId,
    required this.userId,
    required this.title,
    required this.description,
    required this.category,
    required this.productImages,
    required this.price,
    required this.discount,
    required this.stocks,
    required this.isAvailable,
    this.reviews,
    this.comments,
    this.createdAt
  });

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      productId: map['productId'] ?? '',
      userId: map['userId'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      category: map['category'] ?? '',
      productImages: List<String>.from(map['productImages'] ?? []),
      price: (map['price'] ?? 0).toDouble(),
      discount: (map['discount'] ?? 0).toDouble(),
      stocks: map['stocks'] ?? 0,
      isAvailable: map['isAvailable'] ?? true,
      reviews: List<Map<String, dynamic>>.from(map['reviews'] ?? []),
      comments: List<Map<String, dynamic>>.from(map['comments'] ?? []),
      createdAt: map['createdAt'] ?? ''
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'userId': userId,
      'title': title,
      'description': description,
      'category': category,
      'productImages': productImages,
      'price': price,
      'discount': discount,
      'stocks': stocks,
      'isAvailable': isAvailable,
      'reviews': reviews,
      'comments': comments,
      'createdAt':createdAt
    };
  }
}
