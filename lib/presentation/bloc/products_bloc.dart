import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/data_state.dart';
import '../../domain/entities/product.dart';
import '../../domain/usecases/get_products.dart';

// ─── Events ──────────────────────────────────────────────────────────

sealed class ProductsEvent extends Equatable {
  const ProductsEvent();

  @override
  List<Object?> get props => [];
}

final class ProductsLoadRequested extends ProductsEvent {
  const ProductsLoadRequested();
}

// ─── State ───────────────────────────────────────────────────────────

enum ProductsStatus { initial, loading, success, failure }

final class ProductsState extends Equatable {
  const ProductsState({
    this.status = ProductsStatus.initial,
    this.products = const [],
    this.errorMessage,
  });

  final ProductsStatus status;
  final List<Product> products;
  final String? errorMessage;

  ProductsState copyWith({
    ProductsStatus? status,
    List<Product>? products,
    String? errorMessage,
  }) {
    return ProductsState(
      status: status ?? this.status,
      products: products ?? this.products,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, products, errorMessage];
}

// ─── Bloc ────────────────────────────────────────────────────────────

class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  ProductsBloc(this._getProducts) : super(const ProductsState()) {
    on<ProductsLoadRequested>(_onLoad);
  }

  final GetProducts _getProducts;

  Future<void> _onLoad(
    ProductsLoadRequested event,
    Emitter<ProductsState> emit,
  ) async {
    emit(state.copyWith(status: ProductsStatus.loading));
    final result = await _getProducts();
    switch (result) {
      case DataSuccess(:final data):
        emit(state.copyWith(status: ProductsStatus.success, products: data));
      case DataFailure(:final message):
        emit(
          state.copyWith(status: ProductsStatus.failure, errorMessage: message),
        );
    }
  }
}
