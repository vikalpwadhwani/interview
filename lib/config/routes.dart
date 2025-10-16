import 'package:flutter/material.dart';
import '../presentation/screens/login_screen.dart';
import '../presentation/screens/products_screen.dart';
import '../presentation/screens/product_detail_screen.dart';

class AppRoutes {
  static const String login = '/login';
  static const String products = '/products';
  static const String productDetail = '/product-detail';
  static const String initial = login;

  static Map<String, WidgetBuilder> routes = {
    login: (context) => const LoginScreen(),
    products: (context) => const ProductsScreen(),
    productDetail: (context) => const ProductDetailScreen(),
  };
}
