import 'package:blog_app/core/errors/exception.dart';
import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/core/usecase/usecase.dart';
import 'package:blog_app/features/product/data/model/product.dart';
import 'package:blog_app/features/product/domain/repositories/product_repositories.dart';
import 'package:fpdart/fpdart.dart';

class FetchAllProductUseCase implements Usecase<List<ProductModel>, String> {
  final ProductRepositories productRepositories;
  FetchAllProductUseCase(this.productRepositories);
  @override
  Future<Either<Failure, List<ProductModel>>> call(String category) async {
    try {
      return await productRepositories.fetchAllProduct(category);
    } catch (error) {
      throw ServerException(error.toString());
    }
  }
}
