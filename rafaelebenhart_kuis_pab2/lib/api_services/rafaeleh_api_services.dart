import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/rafaeleh_product_model.dart';

class ApiServices {
  static const String baseUrl = 'https://fakestoreapi.com/products';

  Future<List<Products>> gtAllProducts() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode != 200) {
      throw Exception('Gagal Memuat Data Produk');
    }

    final List<dynamic> decoded = jsonDecode(response.body);
    return List<Products>.from(decoded.map((item) => Products.fromJson(item)));
  }
}
