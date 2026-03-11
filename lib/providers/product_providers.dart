import 'package:flutter/material.dart';
import 'package:taghyeer_test/core/services/api_services.dart';

class ProductProvider extends ChangeNotifier {
  final ApiService api = ApiService();

  List products = [];

  bool isLoading = false;
  bool isPaginationLoading = false;

  int skip = 0;
  bool hasMore = true;

  Future<void> fetchProducts({bool loadMore = false}) async {
    try {
      if (loadMore) {
        isPaginationLoading = true;
      } else {
        isLoading = true;
      }

      notifyListeners();

      final response = await api.getProducts(skip);

      List newProducts = response.data['products'];

      if (newProducts.isEmpty) {
        hasMore = false;
      } else {
        skip += 10;
        products.addAll(newProducts);
      }
    } catch (e) {}

    isLoading = false;
    isPaginationLoading = false;

    notifyListeners();
  }
}
