import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';


class GoogleAuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  // Sign in with Google
  Future<Map<String, dynamic>?> signInWithGoogle() async {
    try {
      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null;

      final googleAuth = await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);
      final User? user = userCredential.user;
      
      if (user == null) return null;

      final idToken = await user.getIdToken();

      // Optional: Send to backend
      // final res = await http.post(
      //   Uri.parse("http://10.0.2.2:8080/api/public/login-google"),
      //   headers: {
      //     "Authorization": "Bearer $idToken",
      //   },
      // );
      // final data = jsonDecode(res.body);

      return {
        'id_token': idToken,
        'email': user.email,
        'display_name': user.displayName,
        'uid': user.uid,
        'photo_url': user.photoURL?.toString(),
        // 'backend': data, // Uncomment if needed
      };
    } catch (e) {
      print('Google Sign-In Error: $e');
      rethrow;
    }
  }

  // ✅ ADD THIS METHOD - Sign out from Google and Firebase
  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
      await _auth.signOut();
    } catch (e) {
      print('Google Sign-Out Error: $e');
      rethrow;
    }
  }

  // Check if user is signed in with Google
  Future<bool> isSignedIn() async {
    try {
      final GoogleSignInAccount? currentUser = _googleSignIn.currentUser;
      return currentUser != null;
    } catch (e) {
      return false;
    }
  }

  // Get current user info
  Future<Map<String, dynamic>?> getCurrentUser() async {
    try {
      final GoogleSignInAccount? googleUser = _googleSignIn.currentUser;
      if (googleUser == null) return null;

      return {
        'email': googleUser.email,
        'display_name': googleUser.displayName,
        'photo_url': googleUser.photoUrl,
        'id': googleUser.id,
      };
    } catch (e) {
      return null;
    }
  }

  // Get Firebase user
  User? getFirebaseUser() {
    return _auth.currentUser;
  }

  // Silent sign in (re-authenticate without user interaction)
  Future<Map<String, dynamic>?> silentSignIn() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signInSilently();
      if (googleUser == null) return null;

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential =
          await _auth.signInWithCredential(credential);

      final User? user = userCredential.user;
      if (user == null) return null;

      final idToken = await user.getIdToken();

      return {
        'id_token': idToken,
        'email': user.email,
        'display_name': user.displayName,
        'uid': user.uid,
        'photo_url': user.photoURL?.toString(),
      };
    } catch (e) {
      return null;
    }
  }

  // Disconnect Google account (revoke access)
  Future<void> disconnect() async {
    try {
      await _googleSignIn.disconnect();
      await _auth.signOut();
    } catch (e) {
      print('Google Disconnect Error: $e');
      rethrow;
    }
  }
}