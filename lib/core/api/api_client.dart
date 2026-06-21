// FILE: core/api/api_client.dart

import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiClient {
  final String baseUrl = "http://192.168.100.80:8080/api";

  Future<http.Response> post(
    String path,
    Map<String, dynamic> body, {
    String? token,
  }) async {
    if (token != null) {
      print('========================================');
      print('📤 MENGIRIM TOKEN KE BACKEND:');
      print('Path: $path');
      print('Token length: ${token.length}');
      
      // Decode token
      try {
        final parts = token.split('.');
        if (parts.length == 3) {
          String payload = utf8.decode(base64Url.decode(base64Url.normalize(parts[1])));
          Map<String, dynamic> data = jsonDecode(payload);
          
          int iat = data['iat'] ?? 0;
          int exp = data['exp'] ?? 0;
          
          DateTime issuedAt = DateTime.fromMillisecondsSinceEpoch(iat * 1000);
          DateTime expiresAt = DateTime.fromMillisecondsSinceEpoch(exp * 1000);
          
          print('📅 Token dibuat: $issuedAt');
          print('📅 Token expired: $expiresAt');
          print('✅ Status: ${DateTime.now().isAfter(expiresAt) ? "EXPIRED" : "VALID"}');
        }
      } catch (e) {
        print('⚠️ Gagal decode token: $e');
      }
      print('========================================');
    }

    return http.post(
      Uri.parse("$baseUrl$path"),
      headers: {
        "Content-Type": "application/json",
        if (token != null) "Authorization": "Bearer $token",
      },
      body: jsonEncode(body),
    );
  }

  Future<http.Response> get(
    String path, {
    String? token,
  }) {
    return http.get(
      Uri.parse("$baseUrl$path"),
      headers: {
        if (token != null) "Authorization": "Bearer $token",
      },
    );
  }
}