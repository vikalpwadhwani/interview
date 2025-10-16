import '../models/product_model.dart';
import '../services/api_service.dart';
import '../../core/constants/api_constants.dart';

class ProductRepository {
  Future<ProductsResponse> getProducts({int limit = 20, int skip = 0}) async {
    try {
      final url = '${ApiConstants.products}?limit=$limit&skip=$skip';
      final response = await ApiService.get(url);
      return ProductsResponse.fromJson(response);
    } catch (e) {
      throw Exception('Failed to fetch products: $e');
    }
  }

  Future<ProductModel> getProductById(int id) async {
    try {
      final url = '${ApiConstants.products}/$id';
      final response = await ApiService.get(url);
      return ProductModel.fromJson(response);
    } catch (e) {
      throw Exception('Failed to fetch product: $e');
    }
  }
}
