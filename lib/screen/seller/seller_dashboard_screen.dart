import 'package:flutter/material.dart';
import 'package:warungly/core/auth/merchant_service.dart';
import 'package:warungly/screen/seller/seller_order_screen.dart';
import 'package:warungly/screen/seller/seller_produk_screen.dart';
import 'package:warungly/screen/seller/seller_report_screen.dart';

import 'package:warungly/widget/merchant_dialog.dart';
import 'package:warungly/widget/nav_bottom_seller.dart';

class SellerHomePage extends StatefulWidget {
  const SellerHomePage({super.key});

  @override
  State<SellerHomePage> createState() => _SellerHomePageState();
}

class _SellerHomePageState extends State<SellerHomePage> {
  int _currentIndex = 0;
  bool _hasMerchant = false;
  bool _isLoading = true;
  bool _isInitialized = false;

  final Color primaryGreen = const Color(0xFF62BC71);
  final Color darkGreen = const Color(0xFF2E6F40);
  final Color bgLight = const Color(0xFFF8F9FA);
  final Color textDark = const Color(0xFF1A1A1A);
  final Color strokeCol = const Color(0xFFF5F2F2);

  // ✅ Inisialisasi langsung dengan widget
  final List<Widget> _pages = [
    const SellerHomeContent(),
    const SellerOrdersScreen(),
    MainProductFlow(),
    const SellerReportsScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _checkMerchant();
  }

  Future<void> _checkMerchant() async {
    setState(() => _isLoading = true);
    try {
      final hasMerchant = await MerchantService.hasMerchant();
      setState(() {
        _hasMerchant = hasMerchant;
        _isLoading = false;
        _isInitialized = true;
      });

      // If no merchant, show dialog
      if (!hasMerchant && mounted) {
        _showCreateMerchantDialog();
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _isInitialized = true;
      });
      print('Error checking merchant: $e');
    }
  }

  void _showCreateMerchantDialog() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => CreateMerchantDialog(
            onSuccess: () {
              setState(() {
                _hasMerchant = true;
              });
              // Refresh data setelah merchant dibuat
              _checkMerchant();
            },
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgLight,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            Row(
              children: [
                const SizedBox(width: 4),
                Text(
                  'Food',
                  style: TextStyle(color: textDark, fontWeight: FontWeight.bold, fontSize: 18),
                ),
                Text(
                  'ResQ',
                  style: TextStyle(color: primaryGreen, fontWeight: FontWeight.bold, fontSize: 18),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Badge(
              alignment: Alignment(0.6, -0.6),
              backgroundColor: Colors.red,
              child: Icon(Icons.notifications_none, color: Colors.black54),
            ),
            onPressed: () {},
          ),
          const Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 18,
              backgroundImage: NetworkImage('https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100'),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(2),
          child: Container(color: strokeCol, height: 2),
        ),
      ),
      body: _isLoading
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF5BB76A)),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Memeriksa data toko...',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            )
          : !_hasMerchant
              ? _buildNoMerchantWidget()
              : _pages[_currentIndex],
      bottomNavigationBar: _hasMerchant && !_isLoading
          ? CustomBottomNav(
              currentIndex: _currentIndex,
              onTap: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
            )
          : null,
    );
  }

  Widget _buildNoMerchantWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.store_outlined,
              size: 50,
              color: Colors.green.shade300,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Belum Memiliki Toko',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Buat toko Anda sekarang untuk mulai\nmenjual produk',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.grey,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: _showCreateMerchantDialog,
            icon: const Icon(Icons.add, color: Colors.white),
            label: const Text(
              'Buat Toko Sekarang',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF5BB76A),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// SellerHomeContent tetap sama seperti sebelumnya
class SellerHomeContent extends StatelessWidget {
  const SellerHomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    final Color primaryGreen = const Color(0xFF62BC71);
    final Color darkGreen = const Color(0xFF2E6F40);
    final Color textDark = const Color(0xFF1A1A1A);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: primaryGreen,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Jumlah Penjualan Hari Ini',
                  style: TextStyle(color: Colors.white54, fontSize: 14),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Rp. 250.000',
                  style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                Row(
                  children: const [
                    Icon(Icons.trending_up, color: Colors.white, size: 16),
                    SizedBox(width: 4),
                    Text(
                      '+12% dari kemarin',
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.4,
            children: [
              _buildStatCard(Icons.archive_outlined, '12', 'Surplus Aktif', primaryGreen),
              _buildStatCard(Icons.shopping_cart_outlined, '5', 'Pesanan Masuk', primaryGreen),
              _buildStatCard(Icons.eco_outlined, '45kg', 'CO2 Menyimpan', primaryGreen),
              _buildStatCard(Icons.restaurant_outlined, '84', 'Bagian Disimpan', primaryGreen),
            ],
          ),
          const SizedBox(height: 16),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.black12.withOpacity(0.05)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Analisis Mingguan',
                          style: TextStyle(color: textDark, fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const Text(
                          'Ikhtisar kinerja',
                          style: TextStyle(color: Colors.grey, fontSize: 13),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: const [
                        Text(
                          'Tren Positif',
                          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        Text(
                          'Diperbarui 2 menit yang lalu',
                          style: TextStyle(color: Colors.grey, fontSize: 10),
                        ),
                      ],
                    )
                  ],
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _buildBarChartItem('Mon', 40, false),
                    _buildBarChartItem('Tue', 65, false),
                    _buildBarChartItem('Wed', 45, false),
                    _buildBarChartItem('Thu', 80, false),
                    _buildBarChartItem('Fri', 60, true, color: primaryGreen.withOpacity(0.7)),
                    _buildBarChartItem('Sat', 100, true, color: primaryGreen),
                    _buildBarChartItem('Sun', 85, true, color: darkGreen, isBoldText: true),
                  ],
                )
              ],
            ),
          ),
          const SizedBox(height: 20),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildStatCard(IconData icon, String value, String label, Color iconColor) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black12.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: iconColor, size: 22),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: TextStyle(color: const Color(0xFF1A1A1A), fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: const TextStyle(color: Colors.black87, fontSize: 12),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildBarChartItem(String day, double heightPercentage, bool isActive,
      {Color color = const Color(0xFFEFEFEF), bool isBoldText = false}) {
    return Column(
      children: [
        Container(
          height: 100 * (heightPercentage / 100),
          width: 24,
          decoration: BoxDecoration(
            color: isActive ? color : const Color(0xFFF0F0F0),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          day,
          style: TextStyle(
            color: isBoldText ? Colors.black : Colors.grey,
            fontSize: 12,
            fontWeight: isBoldText ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}