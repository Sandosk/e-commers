import 'package:e_commerce/features/Products/domain/entities/product_response_entity.dart';

abstract class ProductsRepo {
  Future<List<ProductsResponseEntity>> getAllProducts();
}
