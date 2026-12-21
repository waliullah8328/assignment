import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product_model.dart';

class ProductRemoteDataSource {
  ProductRemoteDataSource(this.client);
  final http.Client client;
  static const _baseUrl = 'https://dummyjson.com/products';

  Future<List<ProductModel>> getProducts({
    required int skip,
    String? category,
    String? query,
  }) async {
    final Uri uri;
    if (query != null && query.isNotEmpty) {
      uri = Uri.parse(
        '$_baseUrl/search',
      ).replace(queryParameters: {'q': query, 'limit': '10', 'skip': '$skip'});
    } else if (category != null && category.isNotEmpty && category != 'all') {
      uri = Uri.parse('$_baseUrl/category/${Uri.encodeComponent(category)}')
          .replace(queryParameters: {'limit': '10', 'skip': '$skip'});
    } else {
      uri = Uri.parse(_baseUrl)
          .replace(queryParameters: {'limit': '10', 'skip': '$skip'});
    }
    final response = await client.get(uri).timeout(const Duration(seconds: 15));
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Product service returned ${response.statusCode}.');
    }
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return (data['products'] as List<dynamic>? ?? const [])
        .map((item) => ProductModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<String>> getCategories() async {
    final response = await client
        .get(Uri.parse('$_baseUrl/categories'))
        .timeout(const Duration(seconds: 15));
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Could not load categories (${response.statusCode}).');
    }
    final data = jsonDecode(response.body) as List<dynamic>;
    return data
        .map(
          (item) => item is Map<String, dynamic>
              ? item['slug'].toString()
              : item.toString(),
        )
        .toList();
  }

  Future<ProductModel> getProduct(int id) async {
    final response = await client
        .get(Uri.parse('$_baseUrl/$id'))
        .timeout(const Duration(seconds: 15));
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Could not load this product (${response.statusCode}).');
    }
    return ProductModel.fromJson(
      jsonDecode(response.body) as Map<String, dynamic>,
    );
  }
}
