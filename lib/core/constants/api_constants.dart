class ApiConstants {
    static const String baseUrl ='https://dummyjson.com';
    static const String login ='$baseUrl/auth/login';
    static const String products ='$baseUrl/products';
    static const String productsWithPagination='$baseUrl/products?limit={limit}&skip={skip}';
    static const int productsPerPage =20;
    static const Duration timeout = Duration(seconds:30);
}