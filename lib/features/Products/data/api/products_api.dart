import 'dart:convert';
import 'dart:io';

import 'package:e_commerce/core/network/result_api.dart';
import 'package:e_commerce/features/Products/data/models/product_reponse_dto.dart';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

@lazySingleton
class ProductsApi {
  // ─── Get Products ────────────────────────────────────────────────────────────
  Future<ResultApi<List<ProductsResponseDto>>> getProducts() async {
    return _withRetry(() async {
      final response = await http
          .get(Uri.parse('https://fakestoreapi.com/products'))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List<dynamic> jsonList =
            json.decode(response.body) as List<dynamic>;

        final products = jsonList
            .map((e) => ProductsResponseDto.fromJson(e as Map<String, dynamic>))
            .toList();

        return SuccessApi(products);
      }

      return ErrorApi('Server error: ${response.statusCode}');
    });
  }

  // ─── Retry Helper ────────────────────────────────────────────────────────────
  Future<ResultApi<T>> _withRetry<T>(
    Future<ResultApi<T>> Function() request, {
    int maxAttempts = 3,
  }) async {
    int attempt = 0;

    while (true) {
      try {
        attempt++;
        return await request();
      } on SocketException catch (e) {
        if (attempt >= maxAttempts) return ErrorApi(e.toString());
        await Future.delayed(Duration(seconds: attempt * 2));
      } catch (e) {
        if (attempt >= maxAttempts) return ErrorApi(e.toString());
        await Future.delayed(Duration(seconds: attempt * 2));
      }
    }
  }
}
