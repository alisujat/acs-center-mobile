part of 'product_bloc.dart';

@immutable
sealed class ProductEvent {}

final class AddProductEvent extends ProductEvent {
  final ProductModel product;
  AddProductEvent({required this.product});
}

final class FetchProductList extends ProductEvent {
  final String category;
  FetchProductList(this.category);
}

final class FetchProductById extends ProductEvent {
  final String productId;
  FetchProductById({required this.productId});
}

final class DeleteProduct extends ProductEvent {
  final String productId;
  DeleteProduct({required this.productId});
}

final class UpdateProduct extends ProductEvent {
  final ProductModel product;
  UpdateProduct({required this.product});
}

final class FetchProductAndProductListEvent extends ProductEvent {
  final String productId;
  final String? category;
  FetchProductAndProductListEvent({required this.productId, this.category});
}
