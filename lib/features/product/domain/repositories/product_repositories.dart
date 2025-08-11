import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/features/product/data/model/product.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class ProductRepositories {
  Future<Either<Failure, String>> addProduct(ProductModel product);
  Future<Either<Failure, String>> deleteProduct(String productId);
  Future<Either<Failure, String>> updateProduct(ProductModel product);
  Future<Either<Failure, ProductModel>> fetchProductById(String productId);
  Future<Either<Failure, List<ProductModel>>> fetchAllProduct(String? category);
}
