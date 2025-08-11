part of 'product_bloc.dart';

@immutable
sealed class ProductState {}

final class ProductStateInitial extends ProductState {}

final class ProductStateLoading extends ProductState {}

final class ProductStateFailure extends ProductState {
  final String message;
  ProductStateFailure(this.message);
}

// Base success state
sealed class ProductStateSuccess extends ProductState {}

// Case 1: String response
final class ProductStateSuccessMessage extends ProductStateSuccess {
  final String message;
  ProductStateSuccessMessage(this.message);
}

// Case 2: ProductState model response
final class ProductStateSuccessData extends ProductStateSuccess {
  final ProductModel data;
  ProductStateSuccessData(this.data);
}

// Case 2: ProductState model response
final class ProductStateUpdatesMessage extends ProductStateSuccess {
  final String message;
  ProductStateUpdatesMessage(this.message);
}

// Case 3: List<ProductState> response
final class ProductStateSuccessUserDataList extends ProductStateSuccess {
  final List<ProductModel> dataList;
  ProductStateSuccessUserDataList(this.dataList);
}


// Case 3: List<ProductState> response
final class FetchProductAndPrductList extends ProductStateSuccess {
  final List<ProductModel> dataList;
  final ProductModel data;
  FetchProductAndPrductList(this.dataList, this.data);
}