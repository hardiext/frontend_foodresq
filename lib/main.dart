import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:warungly/firebase_options.dart';
import 'package:warungly/screen/auth/onboarding_screen.dart';
import 'package:warungly/screen/seller/seller_order_screen.dart';
import 'package:warungly/screen/seller/seller_produk_screen.dart';
import 'package:warungly/screen/seller/seller_report_screen.dart';

import 'core/auth/auth_state.dart';
import 'screen/seller/seller_dashboard_screen.dart';
import 'screen/buyer/home_screen.dart';
import 'screen/auth/login_screen.dart';

import 'screen/auth/splash_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    ChangeNotifierProvider(
      create: (_) => AuthState()..init(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthState>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FoodResQ',
      theme: ThemeData(
        fontFamily: 'Poppins',
        primarySwatch: Colors.green,
        useMaterial3: true,
      ),
      routes: {
        '/seller-home': (context) => const SellerHomePage(),
        '/seller-products': (context) => const MainProductFlow(),
        '/seller-orders': (context) => const SellerOrdersScreen(),
        '/seller-reports': (context) => const SellerReportsScreen(),
        '/login': (context) => const LoginScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
      },
      home: Builder(
        builder: (_) {
          if (auth.isLoading) {
            return const SplashPage();
          }

          if (auth.isLoggedIn) {
            if (auth.role == "admin") {
              return const SellerHomePage();
            }

            if (auth.role == "buyer") {
              return const UserHomeScreen();
            }
          }
          
          if (auth.isFirstTime) {
            return const OnboardingScreen();
          }

          return const LoginScreen();
        },
      ),
    );
  }
}