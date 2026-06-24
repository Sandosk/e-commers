import 'package:e_commerce/core/di/service_locator.dart';
import 'package:e_commerce/features/Products/domain/entities/product_response_entity.dart';
import 'package:e_commerce/features/Products/presentation/view/screens/product_details_screen.dart';
import 'package:e_commerce/features/Products/presentation/view/widget/custom_button.dart';
import 'package:e_commerce/features/Products/presentation/view_model/cubit/product_cubit.dart';
import 'package:e_commerce/features/Products/presentation/view_model/cubit/products_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // جلب الـ Cubit من getIt وإرسال الـ Intent مباشرة عند إنشاء الشاشة
      create: (_) => getIt<ProductsCubit>()..intent(FetchProducts()),
      child: const _ProductsBody(),
    );
  }
}

// ─── Body Widget ─────────────────────────────────────────────────────────────
class _ProductsBody extends StatelessWidget {
  const _ProductsBody();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: BlocBuilder<ProductsCubit, ProductsState>(
        builder: (context, state) {
          switch (state) {
            case ProductsInitState() || ProductsLoadingState():
              return const Center(child: CircularProgressIndicator());

            case ProductsSuccessState():
              return ListView.builder(
                itemCount: state.products.length,
                itemBuilder: (context, index) {
                  final product = state.products[index];
                  return ProductListItem(
                    product: product,
                    onDetailsPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ProductDetailsScreen(product: product),
                        ),
                      );
                    },
                  );
                },
              );

            case ProductsErrorState():
              return Center(
                child: Text(
                  state.error,
                  style: const TextStyle(color: Colors.red, fontSize: 16),
                ),
              );
          }
        },
      ),
    );
  }
}

// ─── Reusable Custom Item Widget ─────────────────────────────────────────────
class ProductListItem extends StatelessWidget {
  const ProductListItem({
    super.key,
    required this.product,
    required this.onDetailsPressed,
  });

  final ProductsResponseEntity product;
  final VoidCallback onDetailsPressed;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(product.title),
      subtitle: Text('${product.price} \$'),
      trailing: CustomButton(text: 'Details', onPressed: onDetailsPressed),
    );
  }
}
