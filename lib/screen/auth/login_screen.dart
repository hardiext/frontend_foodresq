import 'package:flutter/material.dart';
import 'package:warungly/core/auth/auth_service.dart';
import 'package:warungly/core/auth/google_service.dart';
import 'package:warungly/screen/auth/forget_password_screen.dart';
import 'package:warungly/screen/auth/register_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:warungly/screen/seller/seller_dashboard_screen.dart';
import 'package:warungly/screen/buyer/home_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final auth = AuthService();
  bool loading = false;
  bool _obscurePassword = true;
  bool _rememberMe = false;
  final Color _SecondaryColor = const Color(0xFF6D4C41);
  String _selectedRole = "customer"; // From toggle switch

  // ============ LOGIN WITH EMAIL ============
  Future<void> login() async {
    setState(() => loading = true);
    try {
      final res = await auth.login(
        emailController.text.trim(),
        passwordController.text.trim(),
      );
      final prefs = await SharedPreferences.getInstance();

      String userRole = res["role"] ?? _selectedRole;
      await prefs.setString("role", userRole);

      print("LOGIN RESPONSE = $res");
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Login success")));

      if (userRole == "admin") {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const SellerHomePage()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const UserHomeScreen()),
        );
      }
    } catch (e) {
      if (!mounted) return;
      String message = "Login gagal";
      if (e.toString().contains("user-not-found")) {
        message = "User tidak ditemukan";
      } else if (e.toString().contains("wrong-password")) {
        message = "Password salah";
      } else if (e.toString().contains("invalid-credential")) {
        message = "Email atau password salah";
      } else if (e.toString().contains("Email belum diverifikasi")) {
        message = "Email belum diverifikasi. Silakan cek email Anda.";
      }
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(
        content: Text(message),
        backgroundColor: Colors.red.shade700,
      ));
    }
    if (mounted) setState(() => loading = false);
  }

  // ============ GET FIREBASE TOKEN FOR POSTMAN ============
  Future<void> getFirebaseTokenForPostman() async {
    try {
      setState(() => loading = true);
      
      final user = FirebaseAuth.instance.currentUser;
      
      if (user == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Tidak ada user yang login. Silakan login terlebih dahulu."),
            backgroundColor: Colors.orange,
          ),
        );
        setState(() => loading = false);
        return;
      }

 
      final token = await user.getIdToken(true);
      
      print('========================================');
      print('=== FIREBASE TOKEN UNTUK POSTMAN ===');
      print('Token: $token');
      print('User UID: ${user.uid}');
      print('User Email: ${user.email}');
      print('User Name: ${user.displayName}');
      print('========================================');
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Token berhasil di-print. Cek console untuk melihat token.",
          ),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 3),
        ),
      );
      
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error mendapatkan token: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
    if (mounted) setState(() => loading = false);
  }

 // FILE: screen/auth/login_screen.dart
Future<void> loginGoogle() async {
    try {
      setState(() => loading = true);
      
      // 🔥 Panggil auth.loginGoogle() yang sudah diperbaiki
      final res = await auth.loginGoogle();
      
      // 🔥 DEBUG: Cek response dari backend
      print('========================================');
      print('📥 RESPONSE DARI BACKEND:');
      print(res);
      print('========================================');
      
      final prefs = await SharedPreferences.getInstance();

      String userRole = res["role"] ?? "customer";
      bool isNewUser = res["is_new_user"] ?? false;
      String userEmail = res["email"] ?? "";
      String userName = res["name"] ?? "";

      // Cek user baru atau existing
      if (isNewUser) {
        // User baru - pilih role
        String selectedRole = _selectedRole;
        
        // Update role di backend
        try {
          final user = FirebaseAuth.instance.currentUser;
          final idToken = await user?.getIdToken(true);
          
          if (idToken != null) {
            await auth.updateRoleGoogle(selectedRole, idToken);
            userRole = selectedRole;
          }
          
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Selamat datang $userName! Akun berhasil dibuat sebagai ${selectedRole == 'admin' ? 'Mitra Toko' : 'Penyelamat'}."),
              backgroundColor: Colors.green,
            ),
          );
        } catch (e) {
          await FirebaseAuth.instance.signOut();
          throw Exception("Gagal menyimpan role: $e");
        }
      } else {
        // User existing
        if (userRole != _selectedRole) {
          String roleName = userRole == "admin" ? "Mitra Toko" : "Penyelamat";
          
          await FirebaseAuth.instance.signOut();
          setState(() => loading = false);
          
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                "Akun ini terdaftar sebagai $roleName. Silakan pilih '$roleName' di toggle di atas.",
              ),
              backgroundColor: Colors.orange,
              duration: const Duration(seconds: 5),
            ),
          );
          return;
        }
        
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Selamat datang kembali!"),
            backgroundColor: Colors.green,
          ),
        );
      }

      // Simpan role di SharedPreferences
      await prefs.setString("role", userRole);
      await prefs.setString("user_email", userEmail);
      await prefs.setString("user_name", userName);

      if (!mounted) return;

      // Navigasi berdasarkan role
      if (userRole == "admin") {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const SellerHomePage()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const UserHomeScreen()),
        );
      }
      
    } catch (e) {
      if (!mounted) return;
      
      // ✅ Logout jika error - menggunakan googleAuth yang sudah dideklarasikan
      try {
        await FirebaseAuth.instance.signOut();
       
      } catch (_) {}
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Login Google gagal: ${e.toString().replaceAll("Exception:", "")}"),
          backgroundColor: Colors.red.shade700,
          duration: const Duration(seconds: 4),
        ),
      );
    }
    
    if (mounted) setState(() => loading = false);
  }



  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 46),

              // LOGO
              Image.asset(
                'assets/images/FoodResQ.png',
                height: 30,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.restaurant_menu,
                    size: 20,
                    color: Color(0xFF5CB85C),
                  );
                },
              ),

              const SizedBox(height: 52),

              // Welcome Text
              const Text(
                "Selamat Datang Kembali!",
                style: TextStyle(fontSize: 14, color: Color(0xFF666666)),
              ),
              const SizedBox(height: 6),
              const Text(
                "Masuk ke Akun Anda!",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 24),

              // TOGGLE PERAN
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF2F2F2),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedRole = "customer"),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: _selectedRole == "customer"
                                ? Colors.white
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: _selectedRole == "customer"
                                ? [
                                    const BoxShadow(
                                      color: Colors.black12,
                                      blurRadius: 4,
                                      offset: Offset(0, 2),
                                    ),
                                  ]
                                : [],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.person_outline,
                                color: _selectedRole == "customer"
                                    ? const Color(0xFF5CB85C)
                                    : Colors.grey,
                                size: 18,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                "Penyelamat",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: _selectedRole == "customer"
                                      ? const Color(0xFF5CB85C)
                                      : const Color(0xFF666666),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedRole = "admin"),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: _selectedRole == "admin"
                                ? Colors.white
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: _selectedRole == "admin"
                                ? [
                                    const BoxShadow(
                                      color: Colors.black12,
                                      blurRadius: 4,
                                      offset: Offset(0, 2),
                                    ),
                                  ]
                                : [],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.store_outlined,
                                color: _selectedRole == "admin"
                                    ? const Color(0xFF5CB85C)
                                    : Colors.grey,
                                size: 18,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                "Mitra Toko",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: _selectedRole == "admin"
                                      ? const Color(0xFF5CB85C)
                                      : const Color(0xFF666666),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // FORM INPUT
              Align(
                alignment: Alignment.centerLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Nama Pengguna atau Email",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF4A4A4A),
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildInputField(
                      controller: emailController,
                      hint: "Masukkan Nama Pengguna...",
                      icon: Icons.person_outline,
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "Kata Sandi",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF4A4A4A),
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildInputField(
                      controller: passwordController,
                      hint: "Masukkan Kata Sandi...",
                      icon: Icons.lock_outline,
                      isPassword: true,
                      obscureText: _obscurePassword,
                      onToggleVisibility: () {
                        setState(() => _obscurePassword = !_obscurePassword);
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // REMEMBER ME & FORGOT PASSWORD
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: 24,
                        height: 24,
                        child: Checkbox(
                          value: _rememberMe,
                          activeColor: const Color(0xFF5CB85C),
                          onChanged: (val) =>
                              setState(() => _rememberMe = val!),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        "Tetap Masuk?",
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF4A4A4A),
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ForgotPasswordScreen(),
                        ),
                      );
                    },
                    child: Text(
                      "Lupa Kata Sandi?",
                      style: TextStyle(
                        fontSize: 14,
                        color: _SecondaryColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),

              // LOGIN BUTTON
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: loading ? null : login,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5CB85C),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: loading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Text(
                              "Masuk ke Akun",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 6),
                            Icon(Icons.arrow_forward_ios, size: 14),
                          ],
                        ),
                ),
              ),
              const SizedBox(height: 16),

              // GET TOKEN BUTTON
             
              const SizedBox(height: 12),

              // OR DIVIDER
              Row(
                children: const [
                  Expanded(
                    child: Divider(thickness: 1, color: Color(0xFFE5E5E5)),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.0),
                    child: Text(
                      "Atau Lanjutkan Dengan",
                      style: TextStyle(color: Color(0xFF888888), fontSize: 13),
                    ),
                  ),
                  Expanded(
                    child: Divider(thickness: 1, color: Color(0xFFE5E5E5)),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // SOCIAL BUTTONS
              Row(
                children: [
                  Expanded(
                    child: _buildSquareSocialButton(
                      onTap: loading ? null : loginGoogle,
                      icon: Image.asset(
                        'assets/images/logo_google.png',
                        width: 25,
                        height: 25,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.g_mobiledata, size: 30);
                        },
                      ),
                      label: "Google",
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildSquareSocialButton(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Fitur Apple Login belum tersedia"),
                          ),
                        );
                      },
                      icon: const Icon(
                        Icons.apple,
                        color: Colors.black,
                        size: 24,
                      ),
                      label: "Apple",
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // REGISTER LINK
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Belum punya akun? ",
                    style: TextStyle(fontSize: 14, color: Color(0xFF666666)),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const RegisterScreen(),
                        ),
                      );
                    },
                    child: Text(
                      "Daftar Sekarang",
                      style: TextStyle(
                        color: _SecondaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  // ============ INPUT FIELD ============
  Widget _buildInputField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool isPassword = false,
    bool obscureText = false,
    VoidCallback? onToggleVisibility,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE0E0E0), width: 1.2),
      ),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        style: const TextStyle(fontSize: 15, color: Colors.black),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Color(0xFFC4C4C4), fontSize: 14),
          border: InputBorder.none,
          prefixIcon: Icon(icon, color: const Color(0xFF666666), size: 22),
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                    obscureText
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: const Color(0xFF666666),
                  ),
                  onPressed: onToggleVisibility,
                )
              : null,
        ),
      ),
    );
  }

  // ============ SOCIAL BUTTON ============
  Widget _buildSquareSocialButton({
    required VoidCallback? onTap,
    required Widget icon,
    required String label,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE0E0E0), width: 1.2),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            icon,
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}