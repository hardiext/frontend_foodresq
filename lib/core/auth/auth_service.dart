import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:warungly/core/auth/token_service.dart';
import '../api/api_client.dart';

class AuthService {
  final api = ApiClient();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  // ============ REGISTER ============
  Future register(
    String email,
    String password,
    String username,
    String role,
  ) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = cred.user!;
    await user.sendEmailVerification();
    final token = await user.getIdToken();

    final res = await api.post(
      "/public/register",
      {
        "id_token": token,
        "name": username,
        "role": role,
      },
    );

    if (res.statusCode != 200) {
      throw Exception(res.body);
    }

    return {
      "message": "Verification email sent",
    };
  }

  // ============ LOGIN ============
  Future login(
    String email,
    String password,
  ) async {
    final cred = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    await cred.user!.reload();

    final user = FirebaseAuth.instance.currentUser!;

    if (!user.emailVerified) {
      await _auth.signOut();
      throw Exception("Email belum diverifikasi");
    }

    final token = await user.getIdToken();

    final res = await api.post(
      "/public/login",
      {
        "id_token": token,
      },
    );

    if (res.statusCode != 200) {
      throw Exception(res.body);
    }

    return jsonDecode(res.body);
  }

  // ============ SELECT ROLE ============
  Future<Map<String, dynamic>> selectRole(
    String role,
    String token,
  ) async {
    final res = await api.post(
      "/user/select-role",
      {
        "role": role,
      },
      token: token,
    );

    return jsonDecode(res.body);
  }

 // FILE: core/auth/auth_service.dart

Future<Map<String, dynamic>> loginGoogle() async {
  try {
    // 1. Google Sign In
    final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
    if (googleUser == null) {
      throw Exception("Google login dibatalkan");
    }

    final googleAuth = await googleUser.authentication;

    // 2. 🔥 SIGN OUT TOTAL DULUAN
    await _auth.signOut();
    await _googleSignIn.signOut();
    await Future.delayed(const Duration(seconds: 2));

    // 3. Firebase Sign In
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    await _auth.signInWithCredential(credential);

    // 4. 🔥 Dapatkan user
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception("Gagal mendapatkan user");
    }

    // 5. 🔥 REAUTHENTICATE - INI YANG PENTING!
    await user.reauthenticateWithCredential(credential);

    // 6. 🔥 Tunggu sebentar agar token refresh selesai
    await Future.delayed(const Duration(seconds: 1));

    // 7. 🔥 Dapatkan token FRESH
    final idToken = await user.getIdToken(true);

    // 8. 🔥 DEBUG: Cek token
    if (idToken != null && idToken.isNotEmpty) {
      final parts = idToken.split('.');
      if (parts.length == 3) {
        String payload = utf8.decode(base64Url.decode(base64Url.normalize(parts[1])));
        Map<String, dynamic> data = jsonDecode(payload);
        
        int iat = data['iat'] ?? 0;
        int exp = data['exp'] ?? 0;
        
        DateTime issuedAt = DateTime.fromMillisecondsSinceEpoch(iat * 1000);
        DateTime expiresAt = DateTime.fromMillisecondsSinceEpoch(exp * 1000);
        
        print('========================================');
        print('✅ TOKEN DARI AuthService.loginGoogle:');
        print('📅 Dibuat: $issuedAt');
        print('📅 Expired: $expiresAt');
        print('📅 Sekarang: ${DateTime.now()}');
        
        if (DateTime.now().isAfter(expiresAt)) {
          print('❌ TOKEN MASIH EXPIRED!');
          print('🔴 Ada masalah dengan Firebase project!');
        } else {
          print('✅ TOKEN VALID!');
        }
        print('========================================');
      }
    }

    // 9. Kirim ke backend
    final res = await api.post(
      "/public/login-google",
      {},
      token: idToken,
    );

    if (res.statusCode != 200) {
      throw Exception(res.body);
    }

    return jsonDecode(res.body);
    
  } catch (e) {
    print('❌ Error login Google: $e');
    rethrow;
  }
}

  // ============ LOGIN GOOGLE WITH TOKEN ============
  Future<Map<String, dynamic>> loginGoogleWithToken(String idToken) async {
    try {
      // 🔥 FIX: Cek apakah token null atau kosong
      if (idToken == null || idToken.isEmpty) {
        throw Exception("Token null atau kosong");
      }

      final res = await api.post(
        "/public/login-google",
        {}, // empty body
        token: idToken,
      );

      if (res.statusCode != 200) {
        throw Exception(res.body);
      }

      return jsonDecode(res.body);
      
    } catch (e) {
      print('Google token login error: $e');
      rethrow;
    }
  }

  // ============ GET GOOGLE ID TOKEN (untuk testing) ============
  Future<String?> getGoogleIdToken() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null;
      
      final GoogleSignInAuthentication googleAuth = 
          await googleUser.authentication;
      
      print('=== GOOGLE ID TOKEN ===');
      print(googleAuth.idToken);
      print('=== END ===');
      
      return googleAuth.idToken;
    } catch (e) {
      print('Error getting Google ID token: $e');
      return null;
    }
  }

  // ============ UPDATE ROLE GOOGLE ============
  Future<Map<String, dynamic>> updateRoleGoogle(String role, String token) async {
    final res = await api.post(
      "/user/update-role-google",
      {"role": role},
      token: token,
    );

    return jsonDecode(res.body);
  }

  // ============ SEND OTP ============
  Future<Map<String, dynamic>> sendOtp(String email) async {
    try {
      final res = await api.post(
        "/forgot-password/send-otp",
        {
          "email": email,
        },
      );

      final data = jsonDecode(res.body);

      if (res.statusCode == 200) {
        return {
          'status': 'success',
          'message': data['message'] ?? 'OTP sent successfully',
        };
      } else {
        return {
          'status': 'error',
          'error': data['error'] ?? data['message'] ?? 'Failed to send OTP',
        };
      }
    } catch (e) {
      return {
        'status': 'error',
        'error': 'Network error: ${e.toString()}',
      };
    }
  }

  // ============ VERIFY OTP ============
  Future<Map<String, dynamic>> verifyOtp(String email, String otp) async {
    try {
      final res = await api.post(
        "/forgot-password/verify-otp",
        {
          "email": email,
          "otp": otp,
        },
      );

      final data = jsonDecode(res.body);

      if (res.statusCode == 200) {
        return {
          'status': 'success',
          'message': data['message'] ?? 'OTP verified',
        };
      } else {
        return {
          'status': 'error',
          'error': data['error'] ?? data['message'] ?? 'Failed to verify OTP',
        };
      }
    } catch (e) {
      return {
        'status': 'error',
        'error': 'Network error: ${e.toString()}',
      };
    }
  }

  // ============ RESET PASSWORD ============
  Future<Map<String, dynamic>> resetPassword(String email, String password) async {
    try {
      final res = await api.post(
        "/forgot-password/reset",
        {
          "email": email,
          "new_password": password,
        },
      );

      final data = jsonDecode(res.body);

      if (res.statusCode == 200) {
        return {
          'status': 'success',
          'message': data['message'] ?? 'Password reset successfully',
        };
      } else {
        return {
          'status': 'error',
          'error': data['error'] ?? data['message'] ?? 'Failed to reset password',
        };
      }
    } catch (e) {
      return {
        'status': 'error',
        'error': 'Network error: ${e.toString()}',
      };
    }
  }

  // ============ LOGOUT ============
  Future logout() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }
}