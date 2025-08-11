import 'dart:math';

import 'package:blog_app/features/product/data/model/product.dart';
import 'package:blog_app/features/product/domain/usecases/add_product.dart';
import 'package:blog_app/features/product/domain/usecases/delete_product.dart';
import 'package:blog_app/features/product/domain/usecases/fetch_all_product.dart';
import 'package:blog_app/features/product/domain/usecases/fetch_by_id.dart';
import 'package:blog_app/features/product/domain/usecases/update_product.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final AddProductUseCase _addProductUseCase;
  final FetchAllProductUseCase _fetchAllProductUseCase;
  final FetchProductByIdUseCase _fetchProductByIdUseCase;
  final DeleteProductUseCase _deleteStatusUseCase;
  final UpdateProductUserCase _updateProductUserCase;
  ProductBloc(
      {required AddProductUseCase addProduct,
      required FetchAllProductUseCase fetchAllProduct,
      required FetchProductByIdUseCase fetchProductById,
      required DeleteProductUseCase deleteProduct,
      required UpdateProductUserCase updateProduct})
      : _addProductUseCase = addProduct,
        _fetchAllProductUseCase = fetchAllProduct,
        _fetchProductByIdUseCase = fetchProductById,
        _deleteStatusUseCase = deleteProduct,
        _updateProductUserCase = updateProduct,
        super(ProductStateInitial()) {
    on<AddProductEvent>((event, emit) async {
      emit(ProductStateLoading());
      try {
        final response = await _addProductUseCase(ProductModel(
            productId: event.product.productId,
            userId: event.product.userId,
            title: event.product.title,
            description: event.product.description,
            category: event.product.category,
            productImages: event.product.productImages,
            price: event.product.price,
            discount: event.product.discount,
            stocks: event.product.stocks,
            isAvailable: true,
            reviews: event.product.reviews,
            comments: event.product.comments,
            createdAt: Timestamp.now()));
        return response.fold(
            (l) => emit(ProductStateSuccessMessage(l.message.toString())),
            (r) => emit(ProductStateSuccessMessage(r)));
      } catch (e) {
        emit(ProductStateFailure(e.toString()));
      }
    });

    on<FetchProductList>((event, emit) async {
      emit(ProductStateLoading());
      try {
        final res = await _fetchAllProductUseCase(event.category);
        return res.fold((l) => emit(ProductStateFailure(l.message.toString())),
            (r) => emit(ProductStateSuccessUserDataList(r)));
      } catch (e) {
        emit(ProductStateFailure(e.toString()));
      }
    });

    on<FetchProductById>((event, emit) async {
      emit(ProductStateLoading());

      try {
        final res = await _fetchProductByIdUseCase(event.productId);
        return res.fold((l) => emit(ProductStateFailure(l.message.toString())),
            (r) => emit(ProductStateSuccessData(r)));
      } catch (e) {
        emit(ProductStateFailure(e.toString()));
      }
    });

    on<DeleteProduct>((event, emit) async {
      emit(ProductStateLoading());

      try {
        final res = await _deleteStatusUseCase(event.productId);
        return res.fold((l) => emit(ProductStateFailure(l.message.toString())),
            (r) => emit(ProductStateSuccessMessage(r)));
      } catch (e) {
        emit(ProductStateFailure(e.toString()));
      }
    });

    on<UpdateProduct>((event, emit) async {
      emit(ProductStateLoading());
      try {
        final res = await _updateProductUserCase(event.product);
        return res.fold((l) => emit(ProductStateFailure(l.message.toString())),
            (r) => emit(ProductStateUpdatesMessage(r.toString())));
      } catch (e) {
        emit(ProductStateFailure(e.toString()));
      }
    });

on<FetchProductAndProductListEvent>((event, emit) async {
  emit(ProductStateLoading());

  try {
    final allProductsResult = await _fetchAllProductUseCase(event.category ?? '');
    final productByIdResult = await _fetchProductByIdUseCase(event.productId);

    // Handle failure in either call
    if (allProductsResult.isLeft()) {
      final error = allProductsResult.fold((l) => l.message, (_) => 'Unknown error');
      return emit(ProductStateFailure(error));
    }

    if (productByIdResult.isLeft()) {
      final error = productByIdResult.fold((l) => l.message, (_) => 'Unknown error');
      return emit(ProductStateFailure(error));
    }

    // Extract data
    final allProducts = allProductsResult.getOrElse((_) => []);
    final productById = productByIdResult.getOrElse((_) => throw Exception('No product found'));

    // Emit success state
    emit(FetchProductAndPrductList(allProducts, productById));
  } catch (e) {
    emit(ProductStateFailure(e.toString()));
  }
});


  }
}
