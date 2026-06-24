import 'package:e_commerce/features/Products/domain/entities/product_response_entity.dart';
import 'package:e_commerce/features/Products/domain/repositories/repo/products_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetProductDataUseCase {
  GetProductDataUseCase(this._repo);

  final ProductsRepo _repo;

  Future<List<ProductsResponseEntity>> call() => _repo.getAllProducts();
}
