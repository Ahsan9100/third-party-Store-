import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class ProductService {
  final String baseUrl = "https://dummyjson.com/products";

  Future<List<ProductModel>> getProducts() async {
    try {
      // Send GET Request
      final response = await http.get(
        Uri.parse(baseUrl),
      );

      // Check if request is successful
      if (response.statusCode == 200) {
        // Convert JSON String to Dart Map
        final data = jsonDecode(response.body);

        // Get Products List
        final List products = data["products"];

        // Convert JSON List to ProductModel List
        return products
            .map((product) => ProductModel.fromJson(product))
            .toList();
      } else {
        throw Exception(
          "Failed to load products. Status Code: ${response.statusCode}",
        );
      }
    } catch (e) {
      throw Exception("Error: $e");
    }
  }
}
