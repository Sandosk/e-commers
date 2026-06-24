import 'package:e_commerce/features/Products/domain/entities/product_response_entity.dart';
import 'package:flutter/foundation.dart';

// ─── Products States ─────────────────────────────────────────────────────────
@immutable
sealed class ProductsState {}

class ProductsInitState extends ProductsState {}

class ProductsLoadingState extends ProductsState {}

class ProductsSuccessState extends ProductsState {
  ProductsSuccessState(this.products);
  final List<ProductsResponseEntity> products;
}

class ProductsErrorState extends ProductsState {
  ProductsErrorState(this.error);
  final String error;
}

// ─── Products Intents (MVI) ──────────────────────────────────────────────────
sealed class ProductsIntent {}

class FetchProducts extends ProductsIntent {}
