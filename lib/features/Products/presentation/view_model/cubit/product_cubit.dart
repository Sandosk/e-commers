import 'package:e_commerce/features/Products/domain/usecases/get_product_data_use_case.dart';
import 'package:e_commerce/features/Products/presentation/view_model/cubit/products_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit(this._getProductDataUseCase) : super(ProductsInitState());

  final GetProductDataUseCase _getProductDataUseCase;

  // ─── MVI Intent Handler ────────────────────────────────────────────────────
  Future<void> intent(ProductsIntent event) async {
    switch (event) {
      case FetchProducts():
        await _getProducts();
    }
  }

  // ─── Get Products Logic ────────────────────────────────────────────────────
  Future<void> _getProducts() async {
    emit(ProductsLoadingState());

    try {
      // استدعاء الـ UseCase مباشرة
      final products = await _getProductDataUseCase();

      if (!isClosed) {
        emit(ProductsSuccessState(products));
      }
    } catch (e) {
      if (!isClosed) {
        // استخلاص رسالة الخطأ بناءً على الـ Exception المرمي من الـ Data Source
        final errorMessage = e.toString().replaceAll('Exception: ', '');
        emit(ProductsErrorState(errorMessage));
      }
    }
  }
}
