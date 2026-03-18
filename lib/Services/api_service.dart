import 'dart:convert';

import 'package:drf_ecommerce_app/Models/product_model.dart';
import 'package:http/http.dart' as http;

Future<List<Product>> fetchProducts() async {
  final response = await http.get(
    Uri.parse('http://10.0.2.2:8000/products/'),
    headers: {'Accept': 'application/json'},
  );
  print('Response body: ${response.body}'); // <<< Add this
  print('Response status: ${response.statusCode}');

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    print('Decoded data type: ${data.runtimeType}'); // Map or List?

    if (data is List) {
      return data.map((json) => Product.fromJson(json)).toList();
    } else if (data is Map && data.containsKey('results')) {
      return (data['results'] as List)
          .map((json) => Product.fromJson(json))
          .toList();
    } else {
      throw Exception('Unexpected JSON format');
    }
  } else {
    throw Exception('Failed to load products');
  }
}