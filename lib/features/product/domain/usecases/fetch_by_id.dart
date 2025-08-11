import 'package:blog_app/core/errors/exception.dart';
import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/core/usecase/usecase.dart';
import 'package:blog_app/features/product/data/model/product.dart';
import 'package:blog_app/features/product/domain/repositories/product_repositories.dart';
import 'package:fpdart/fpdart.dart';

class FetchProductByIdUseCase implements Usecase<ProductModel, String> {
  final ProductRepositories productRepositories;
  FetchProductByIdUseCase(this.productRepositories);
  @override
  Future<Either<Failure, ProductModel>> call(String statusId) async {
    try {
      return await productRepositories.fetchProductById(statusId);
    } catch (error) {
      throw ServerException(error.toString());
    }
  }
}
