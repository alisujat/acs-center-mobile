import 'package:blog_app/core/errors/exception.dart';
import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/features/product/data/model/product.dart';
import 'package:blog_app/features/product/data/product_remote_data_source.dart/product_data_source.dart';
import 'package:blog_app/features/product/domain/repositories/product_repositories.dart';
import 'package:fpdart/fpdart.dart';

class ProductRepoImpl implements ProductRepositories {
  final ProductRemoteDataSource productRemoteDataSource;
  ProductRepoImpl(this.productRemoteDataSource);

  @override
  Future<Either<Failure, String>> addProduct(ProductModel product) async {
    try {
      final response = await productRemoteDataSource.addProduct(product);
      if (response == '') {
        throw ServerException('Product not found');
      }
      return right(response);
    } catch (error) {
      throw left(ServerException(error.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> deleteProduct(String productId) async{
        try {
      final response = await productRemoteDataSource.deleteProduct(productId);
      if (response == '') {
        throw ServerException('User status not found');
      }
      return right(response);
    } catch (error) {
      throw left(ServerException(error.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ProductModel>>> fetchAllProduct(String? category) async{
      try {
      final response = await productRemoteDataSource.fetchAllProduct(category ?? '');
      if (response.isEmpty) {
        throw ServerException('Product list not found');
      }
      return right(response);
    } catch (error) {
      throw left(ServerException(error.toString()));
    }
  }

  @override
  Future<Either<Failure, ProductModel>> fetchProductById(
      String productId) async{
           try {
      final response = await productRemoteDataSource.fetchProductById(productId);
      if (response == null) {
        throw ServerException('Product not found');
      }
      return right(response);
    } catch (error) {
      throw left(ServerException(error.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> updateProduct(ProductModel product) async{
      try {
      final response = await productRemoteDataSource.updateProduct(product);
      if (response == '') {
        throw ServerException('Product not found');
      }
      return right(response);
    } catch (error) {
      throw left(ServerException(error.toString()));
    }
  }
}
