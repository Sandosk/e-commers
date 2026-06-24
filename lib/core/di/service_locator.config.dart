// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:e_commerce/features/Products/data/api/products_api.dart'
    as _i557;
import 'package:e_commerce/features/Products/data/repositories/datasource/product_remote_data_source.dart'
    as _i910;
import 'package:e_commerce/features/Products/data/repositories/repo/product_repo_imp.dart'
    as _i660;
import 'package:e_commerce/features/Products/domain/repositories/datasources/products_data_source.dart'
    as _i446;
import 'package:e_commerce/features/Products/domain/repositories/repo/products_repo.dart'
    as _i396;
import 'package:e_commerce/features/Products/domain/usecases/get_product_data_use_case.dart'
    as _i76;
import 'package:e_commerce/features/Products/presentation/view_model/cubit/product_cubit.dart'
    as _i53;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i557.ProductsApi>(() => _i557.ProductsApi());
    gh.factory<_i446.ProductsDataSource>(
      () => _i910.ProductsRemoteDataSource(gh<_i557.ProductsApi>()),
    );
    gh.factory<_i396.ProductsRepo>(
      () => _i660.ProductsRepoImpl(gh<_i446.ProductsDataSource>()),
    );
    gh.factory<_i76.GetProductDataUseCase>(
      () => _i76.GetProductDataUseCase(gh<_i396.ProductsRepo>()),
    );
    gh.factory<_i53.ProductsCubit>(
      () => _i53.ProductsCubit(gh<_i76.GetProductDataUseCase>()),
    );
    return this;
  }
}
