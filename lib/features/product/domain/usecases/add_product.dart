import 'package:blog_app/core/errors/exception.dart';
import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/core/usecase/usecase.dart';
import 'package:blog_app/features/product/data/model/product.dart';
import 'package:blog_app/features/product/domain/repositories/product_repositories.dart';
import 'package:fpdart/fpdart.dart';

class AddProductUseCase implements Usecase<String, ProductModel> {
  final ProductRepositories productRepositories;
AddProductUseCase(this.productRepositories);
  @override
  Future<Either<Failure, String>> call(ProductModel product) async {
    try {
      return await productRepositories.addProduct(product);
    } catch (error) {
      throw ServerException(error.toString());
    }
  }
}
