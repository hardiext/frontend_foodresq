import 'package:firebase_auth/firebase_auth.dart';

class TokenService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;

  static Future<String?> getToken() async {
    try {
      final User? user = _auth.currentUser;
      if (user == null) {
        print('❌ No user logged in');
        return null;
      }
      
      String? token = await user.getIdToken(true);
      print('✅ Token obtained: ${token?.substring(0, 50)}...');
      return token;
    } catch (e) {
      print('❌ Error getting token: $e');
      return null;
    }
  }

  static Future<void> refreshToken() async {
    try {
      final User? user = _auth.currentUser;
      if (user != null) {
        await user.getIdToken(true);
        print('✅ Token refreshed');
      }
    } catch (e) {
      print('❌ Error refreshing token: $e');
    }
  }
}