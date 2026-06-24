import 'package:e_commerce/features/Products/domain/entities/product_response_entity.dart';

abstract class ProductsDataSource {
  Future<List<ProductsResponseEntity>> getAllProducts();
}
