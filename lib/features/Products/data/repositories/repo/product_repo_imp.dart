import 'package:e_commerce/features/Products/domain/entities/product_response_entity.dart';
import 'package:e_commerce/features/Products/domain/repositories/datasources/products_data_source.dart';
import 'package:e_commerce/features/Products/domain/repositories/repo/products_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ProductsRepo)
class ProductsRepoImpl implements ProductsRepo {
  ProductsRepoImpl(this._dataSource);

  final ProductsDataSource _dataSource;

  // ─── Get All Products ────────────────────────────────────────────────────────
  @override
  Future<List<ProductsResponseEntity>> getAllProducts() =>
      _dataSource.getAllProducts();
}
