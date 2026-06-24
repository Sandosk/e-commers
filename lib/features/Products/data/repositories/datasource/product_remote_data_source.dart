import 'package:e_commerce/core/network/result_api.dart';
import 'package:e_commerce/features/Products/data/api/products_api.dart';
import 'package:e_commerce/features/Products/domain/entities/product_response_entity.dart';
import 'package:e_commerce/features/Products/domain/repositories/datasources/products_data_source.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ProductsDataSource)
class ProductsRemoteDataSource implements ProductsDataSource {
  ProductsRemoteDataSource(this._api);

  final ProductsApi _api;

  // ─── Get All Products ────────────────────────────────────────────────────────
  @override
  Future<List<ProductsResponseEntity>> getAllProducts() async {
    final result = await _api.getProducts();

    switch (result) {
      case SuccessApi():
        // هنا بنعمل map لكل Dto ونحوله لـ Entity باستخدام ميثود toEntity()
        return result.data.map((dto) => dto.toEntity()).toList();

      case ErrorApi():
        throw Exception(result.message);
    }
  }
}
