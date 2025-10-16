import 'package:demo/data/repositories/product_repository.dart';
import 'package:flutter/material.dart';
import '../../data/models/product_model.dart';
import '../../core/constants/api_constants.dart';

class ProductProvider extends ChangeNotifier {
  final ProductRepository _productRepository = ProductRepository();
  
  List<ProductModel> _products = [];
  bool _isLoading = false;
  bool _isLoadingMore = false;
  String? _errorMessage;
  int _currentPage = 0;
  int _totalProducts = 0;
  bool _hasMore = true;

  List<ProductModel> get products => _products;
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;
  String? get errorMessage => _errorMessage;
  bool get hasMore => _hasMore;
  int get totalProducts => _totalProducts;

  Future<void> fetchProducts({bool refresh = false}) async {
    if (refresh) {
      _currentPage = 0;
      _products.clear();
      _hasMore = true;
    }

    if (_isLoading || _isLoadingMore || !_hasMore) return;

    if (_currentPage == 0) {
      _isLoading = true;
    } else {
      _isLoadingMore = true;
    }
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _productRepository.getProducts(
        limit: ApiConstants.productsPerPage,
        skip: _currentPage * ApiConstants.productsPerPage,
      );

      _products.addAll(response.products);
      _totalProducts = response.total;
      _currentPage++;
      
      // Check if there are more products to load
      _hasMore = _products.length < _totalProducts;

      _isLoading = false;
      _isLoadingMore = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _isLoading = false;
      _isLoadingMore = false;
      notifyListeners();
    }
  }

  Future<void> refreshProducts() async {
    await fetchProducts(refresh: true);
  }
}
