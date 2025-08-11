import 'package:blog_app/core/errors/exception.dart';
import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/core/usecase/usecase.dart';
import 'package:blog_app/features/product/domain/repositories/product_repositories.dart';
import 'package:fpdart/fpdart.dart';

class DeleteProductUseCase implements Usecase<String, String> {
  final ProductRepositories productRepositories;
  DeleteProductUseCase(this.productRepositories);
  @override
  Future<Either<Failure, String>> call(String pId) async {
    try {
      return await productRepositories.deleteProduct(pId);
    } catch (error) {
      throw ServerException(error.toString());
    }
  }
}
