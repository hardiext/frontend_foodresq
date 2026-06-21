import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:warungly/core/auth/token_service.dart';

class MerchantService {
  static const String baseUrl = 'http://192.168.100.80:8080/api';

  static Future<bool> hasMerchant() async {
    try {
      final token = await TokenService.getToken();
      if (token == null) {
        return false;
      }

      final response = await http.get(
        Uri.parse('$baseUrl/merchant/check'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['has_merchant'] ?? false;
      }
      return false;
    } catch (e) {
      print('Error checking merchant: $e');
      return false;
    }
  }

  static Future<Map<String, dynamic>?> createMerchant({
    required String storeName,
    required String description,
    required String address,
  }) async {
    try {
      final token = await TokenService.getToken();
      if (token == null) {
        throw Exception('Token not found');
      }

      final response = await http.post(
        Uri.parse('$baseUrl/merchant/create'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'store_name': storeName,
          'description': description,
          'address': address,
        }),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to create merchant: ${response.body}');
      }
    } catch (e) {
      print('Error creating merchant: $e');
      return null;
    }
  }

  static Future<Map<String, dynamic>?> getMerchant() async {
    try {
      final token = await TokenService.getToken();
      if (token == null) {
        return null;
      }

      final response = await http.get(
        Uri.parse('$baseUrl/merchant/profile'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['data'];
      }
      return null;
    } catch (e) {
      print('Error getting merchant: $e');
      return null;
    }
  }
}