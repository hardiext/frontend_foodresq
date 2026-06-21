import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:warungly/core/auth/token_service.dart';

class ProductService {
  static const String baseUrl = 'http://192.168.100.80:8080/api';

  // 🔥 GET PRODUCTS BY MERCHANT (From token)
  static Future<List<Map<String, dynamic>>> getProducts() async {
    try {
      final token = await TokenService.getToken();
      if (token == null) {
        throw Exception('Token not found');
      }

      print('📤 Fetching products for merchant...');
      
      final response = await http.get(
        Uri.parse('$baseUrl/store/products'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      print('📥 Response Status: ${response.statusCode}');
      print('📥 Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        
        // ✅ Handle null data safely
        final List<dynamic> products = data['data'] ?? [];
        print('✅ Found ${products.length} products');
        
        return products.map((e) => Map<String, dynamic>.from(e)).toList();
      } else {
        throw Exception('Failed to fetch products: ${response.body}');
      }
    } catch (e) {
      print('❌ Error fetching products: $e');
      return []; // ✅ Return empty array on error
    }
  }

  // Create product
  static Future<Map<String, dynamic>?> createProduct(Map<String, dynamic> productData) async {
    try {
      final token = await TokenService.getToken();
      if (token == null) {
        throw Exception('Token not found');
      }

      final response = await http.post(
        Uri.parse('$baseUrl/store/products'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(productData),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to create product: ${response.body}');
      }
    } catch (e) {
      print('Error creating product: $e');
      return null;
    }
  }

  // Delete product
  static Future<bool> deleteProduct(String productId) async {
    try {
      final token = await TokenService.getToken();
      if (token == null) {
        throw Exception('Token not found');
      }

      final response = await http.delete(
        Uri.parse('$baseUrl/store/products/$productId'),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      return response.statusCode == 200 || response.statusCode == 204;
    } catch (e) {
      print('Error deleting product: $e');
      return false;
    }
  }

  // Get single product
  static Future<Map<String, dynamic>?> getProduct(String productId) async {
    try {
      final token = await TokenService.getToken();
      if (token == null) {
        throw Exception('Token not found');
      }

      final response = await http.get(
        Uri.parse('$baseUrl/store/products/$productId'),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['data'];
      } else {
        return null;
      }
    } catch (e) {
      print('Error getting product: $e');
      return null;
    }
  }

  // Update product
  static Future<bool> updateProduct(String productId, Map<String, dynamic> data) async {
    try {
      final token = await TokenService.getToken();
      if (token == null) {
        throw Exception('Token not found');
      }

      final response = await http.put(
        Uri.parse('$baseUrl/store/products/$productId'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(data),
      );

      return response.statusCode == 200;
    } catch (e) {
      print('Error updating product: $e');
      return false;
    }
  }
}