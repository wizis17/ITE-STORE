import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../models/product.dart';
import 'environment_service.dart';

class ProductApi {
  const ProductApi();

  static const String _productsPath = 'products.json';
  static const String _webProxyBase = 'http://localhost:8081';

  static Uri productsUri({String? baseUrl}) {
    final activeBaseUrl = baseUrl ?? EnvironmentService.baseUrl;
    final fullUrl = '$activeBaseUrl$_productsPath';
    if (kIsWeb) {
      return Uri.parse('$_webProxyBase/api/products')
          .replace(queryParameters: {'envUrl': fullUrl});
    }

    return Uri.parse(fullUrl);
  }

  static String proxyImageUrl(String imageUrl) {
    if (!kIsWeb) {
      return imageUrl;
    }

    return Uri.parse('$_webProxyBase/api/image')
        .replace(queryParameters: {'url': imageUrl})
        .toString();
  }

  static Future<List<Product>> fetchProducts({
    String? baseUrl,
  }) async {
    final activeBaseUrl = baseUrl ?? EnvironmentService.baseUrl;
    final response = await _getProducts(baseUrl: activeBaseUrl);
    if (response.statusCode != 200) {
      throw ProductApiException(
        'Failed to load products (${response.statusCode}).',
      );
    }

    final decoded = jsonDecode(response.body);
    if (decoded is! List) {
      throw const FormatException('Unexpected product format.');
    }

    return decoded
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  static Future<http.Response> _getProducts({required String baseUrl}) async {
    try {
      return await http.get(productsUri(baseUrl: baseUrl));
    } on http.ClientException catch (error) {
      throw ProductApiException(error.message);
    }
  }
}

class ProductApiException implements Exception {
  const ProductApiException(this.message);

  final String message;

  @override
  String toString() => message;
}
