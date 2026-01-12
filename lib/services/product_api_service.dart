import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class ProductApiService {
  static const String baseUrl = "https://dummyjson.com";

  Future<List<Product>> getProducts(int skip) async {
    final response = await http.get(
      Uri.parse("$baseUrl/products?limit=10&skip=$skip"),
    );

    final data = json.decode(response.body);
    return (data['products'] as List)
        .map((e) => Product.fromJson(e))
        .toList();
  }

  Future<Product> getProductById(int id) async {
    final response =
    await http.get(Uri.parse("$baseUrl/products/$id"));
    return Product.fromJson(json.decode(response.body));
  }

  Future<void> updateProduct(
      int id, String title, int price, String description) async {
    await http.put(
      Uri.parse("$baseUrl/products/$id"),
      headers: {"Content-Type": "application/json"},
      body: json.encode({
        "title": title,
        "price": price,
        "description": description,
      }),
    );
  }
}
