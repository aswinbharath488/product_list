import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/product_api_service.dart';

class ProductProvider extends ChangeNotifier {
  final ProductApiService _api = ProductApiService();

  List<Product> products = [];

  bool isLoading = false;
  bool isMoreLoading = false;
  bool hasMore = true;

  int _skip = 0;
  final int _limit = 10;

  /// FETCH PRODUCTS WITH PAGINATION
  Future<void> fetchProducts({bool loadMore = false}) async {
    if (isLoading || isMoreLoading || !hasMore) return;

    if (loadMore) {
      isMoreLoading = true;
    } else {
      isLoading = true;
      products.clear();
      _skip = 0;
      hasMore = true;
    }

    notifyListeners();

    final newProducts = await _api.getProducts(_skip);

    if (newProducts.length < _limit) {
      hasMore = false;
    }

    products.addAll(newProducts);
    _skip += _limit;

    isLoading = false;
    isMoreLoading = false;
    notifyListeners();
  }

  Future<Product> fetchProductDetails(int id) {
    return _api.getProductById(id);
  }

  Future<void> updateProduct(
      int id,
      String title,
      int price,
      String description,
      ) async {
    await _api.updateProduct(id, title, price, description);
  }
}
