import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/auth/auth_state.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final Color _primaryColor = const Color(0xFF5CB85C); 

  final Color _textColor = const Color(0xFF1A1A1A);
  final Color _mutedTextColor = const Color.fromARGB(255, 33, 32, 32);

  @override
  Widget build(BuildContext context) {
    final authState = Provider.of<AuthState>(context, listen: false);

    final List<Map<String, dynamic>> onboardingData = [
      {
        "isGetStarted": false,
        "crossAxisAlignment": CrossAxisAlignment.start,
        "textAlign": TextAlign.left,
        "textAlignment": Alignment.centerLeft,
        "headlineBold": "Kurangi\nFood ",
        "headlineItalic": "Waste",
        "title": "Selamatkan Makanan,\nKurangi Limbah",
        "desc": "Ambil makanan surplus dari restoran sekitar sebelum terbuang sia-sia.",
        "widget": Image.asset(
          'assets/images/onboarding_1.png',
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) => const Icon(Icons.fastfood, size: 180, color: Color(0xFF5CB85C)),
        ),
      },
      {
        "isGetStarted": false,
        "crossAxisAlignment": CrossAxisAlignment.end,
        "textAlign": TextAlign.right,
        "textAlignment": Alignment.centerRight,
        "headlineBold": "Hemat\nTanpa ",
        "headlineItalic": "Ribet",
        "title": "Ambil Makanan Favoritmu\ndengan Mudah",
        "desc": "Pesan makanan rescue dari restoran sekitar dan ambil tanpa antre panjang.",
        "widget": Image.asset(
          'assets/images/onboarding_2.png',
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) => const Icon(Icons.shopping_bag_outlined, size: 180, color: Color(0xFF5CB85C)),
        ),
      },
      {
        "isGetStarted": false,
        "crossAxisAlignment": CrossAxisAlignment.start,
        "textAlign": TextAlign.left,
        "textAlignment": Alignment.centerLeft,
        "headlineBold": "Progress\n",
        "headlineItalic": "Tersimpan",
        "title": "Dampak Nyata Setiap\nPesanan",
        "desc": "Setiap makanan yang kamu selamatkan mengurangi limbah dan emisi karbon",
        "widget": Image.asset(
          'assets/images/onborading3.png',
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) => const Icon(Icons.shopping_bag_outlined, size: 180, color: Color(0xFF5CB85C)),
        ),
      },
      {
        "isGetStarted": true,
        "crossAxisAlignment": CrossAxisAlignment.center,
        "textAlign": TextAlign.center,
        "textAlignment": Alignment.center,
        "title": "Siap Menyelamatkan Makanan?",
        "desc": "Gabung sekarang dan nikmati makanan lezat sekaligus menjaga bumi kita tetap sehat.",
        "widget": Image.asset(
          'assets/images/onboarding_4.png',
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) => const Icon(Icons.shopping_bag_outlined, size: 180, color: Color(0xFF5CB85C)),
        ),
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: onboardingData.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) {
                  final item = onboardingData[index];
                  final isLastPage = item["isGetStarted"] == true;

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      crossAxisAlignment: item["crossAxisAlignment"] as CrossAxisAlignment,
                      children: [
                        // Menggunakan kondisi dinamis: jika halaman terakhir, jarak atas ditambah agar teks turun
                        SizedBox(height: isLastPage ? 32 : 22),
                        
                        // LOGO: Slide terakhir otomatis ke tengah & fontSize 30
                        Align(
                          alignment: isLastPage ? Alignment.center : Alignment.centerLeft,
                          child: FoodResQText(fontSize: isLastPage ? 30 : 20,),
                        ),
                        
                        const SizedBox(height: 22),
                        
                        // HEADLINE (Hanya muncul jika BUKAN halaman terakhir)
                        if (!isLastPage) ...[
                          Align(
                            alignment: item["textAlignment"] as Alignment,
                            child: RichText(
                              textAlign: item["textAlign"] as TextAlign,
                              text: TextSpan(
                                style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: _textColor, height: 1.2, fontFamily: 'sans-serif'),
                                children: [
                                  TextSpan(text: item["headlineBold"]),
                                  TextSpan(text: item["headlineItalic"], style: const TextStyle(fontWeight: FontWeight.normal, fontStyle: FontStyle.italic, color: Colors.grey)),
                                ],
                              ),
                            ),
                          ),
                        ],

                        // AREA GAMBAR: Tetap besar menggunakan Expanded, tapi nempel ke bawah
                        Expanded(
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: ShaderMask(
                              shaderCallback: (rect) => const LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [Colors.white, Colors.white, Colors.transparent],
                                stops: [0.0, 0.7, 1.0],
                              ).createShader(Rect.fromLTRB(0, 0, rect.width, rect.height)),
                              blendMode: BlendMode.dstIn,
                              child: item["widget"] as Widget,
                            ),
                          ),
                        ),

                        // Bagian Teks Bawah (Judul & Deskripsi)
                        Center(
                          child: Column(
                            children: [
                              const SizedBox(height: 20),
                              Text(
                                item["title"]!,
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: _textColor, height: 1.3),
                              ),
                              const SizedBox(height: 12),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                child: Text(
                                  item["desc"]!,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(fontSize: 14, color: _mutedTextColor, height: 1.5),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 32),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Indikator Titik (Dots)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                onboardingData.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 6,
                  width: _currentPage == index ? 16 : 6,
                  decoration: BoxDecoration(
                    color: _currentPage == index ? _primaryColor : const Color(0xFFE0DCD8),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),

            // Tombol Navigasi Bawah
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_currentPage == onboardingData.length - 1) {
                          authState.completeOnboarding();
                        } else {
                          _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _primaryColor,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                      ),
                      child: Text(
                        _currentPage == onboardingData.length - 1 ? "Mulai ResQ" : "Selanjutnya",
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton(
                      onPressed: () => authState.completeOnboarding(),
                      style: _currentPage == onboardingData.length - 1
                          ? OutlinedButton.styleFrom(
                              side: const BorderSide(color: Color.fromARGB(255, 243, 243, 243), width: 1.5),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                            )
                          : OutlinedButton.styleFrom(
                              side: BorderSide.none,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                            ),
                      child: Text(
                        _currentPage == onboardingData.length - 1 ? "Tidak Memiliki Akun" : "Lewati",
                        style: TextStyle(
                          color: _currentPage == onboardingData.length - 1 ? Colors.black : _textColor,
                          fontSize: 14,
                          fontWeight: _currentPage == onboardingData.length - 1 ? FontWeight.w600 : FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FoodResQText extends StatelessWidget {
  final double fontSize;
  const FoodResQText({super.key, this.fontSize = 20});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontSize: fontSize, 
          fontWeight: FontWeight.bold,
          fontFamily: 'sans-serif',
        ),
        children: const [
          TextSpan(text: 'Food', style: TextStyle(color: Color(0xFF6D4C41))),
          TextSpan(text: 'Res', style: TextStyle(color: Color(0xFF66BB6A))),
          TextSpan(text: 'Q', style: TextStyle(color: Color(0xFF6D4C41))),
        ],
      ),
    );
  }
}