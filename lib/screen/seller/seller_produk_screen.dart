import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:warungly/core/auth/produk_service.dart';
import 'package:warungly/screen/seller/add_produk_screen.dart';

class MainProductFlow extends StatefulWidget {
  const MainProductFlow({super.key});

  @override
  State<MainProductFlow> createState() => _MainProductFlowState();
}

class _MainProductFlowState extends State<MainProductFlow> {
  int _currentScreenIndex = 0;
  List<Map<String, dynamic>> _products = [];
  bool _isLoading = true;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _fetchProducts();
  }

  // 🔥 FETCH DATA DARI BACKEND
  Future<void> _fetchProducts() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      final products = await ProductService.getProducts();
      setState(() {
        _products = products;
        _isLoading = false;
        // Jika ada produk, tampilkan list view
        if (_products.isNotEmpty) {
          _currentScreenIndex = 2;
        } else {
          _currentScreenIndex = 0;
        }
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = e.toString();
      });
    }
  }

  void _navigateToAddProduct() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddProdukScreen(),
      ),
    );
    
    // 🔥 REFRESH DATA SETELAH TAMBAH PRODUK
    if (result == true) {
      await _fetchProducts();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✅ Produk berhasil ditambahkan!'),
          backgroundColor: Color(0xFF5BB76A),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _navigateToList() {
    setState(() {
      _currentScreenIndex = 2;
    });
  }

  // 🔥 HAPUS PRODUK
  Future<void> _deleteProduct(String productId, int index) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Hapus Produk'),
          content: const Text('Apakah Anda yakin ingin menghapus produk ini?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Batal'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );

    if (confirm == true) {
      try {
        final success = await ProductService.deleteProduct(productId);
        if (success) {
          setState(() {
            _products.removeAt(index);
            if (_products.isEmpty) {
              _currentScreenIndex = 0;
            }
          });
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Produk berhasil dihapus'),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Gagal menghapus produk'),
              backgroundColor: Colors.orange,
            ),
          );
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: _isLoading
            ? const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF5BB76A)),
                    ),
                    SizedBox(height: 16),
                    Text('Memuat produk...'),
                  ],
                ),
              )
            : _errorMessage.isNotEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error_outline, size: 60, color: Colors.red),
                        const SizedBox(height: 16),
                        Text('Error: $_errorMessage'),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: _fetchProducts,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF5BB76A),
                          ),
                          child: const Text('Coba Lagi'),
                        ),
                      ],
                    ),
                  )
                : IndexedStack(
                    index: _currentScreenIndex,
                    children: [
                      // Screen 0: Empty State
                      _buildEmptyStateScreen(),
                      
                      // Screen 1: Success (tampilkan jika produk baru ditambahkan)
                      _buildSuccessScreen(),
                      
                      // Screen 2: List View (tampilkan semua produk)
                      _buildProductListScreen(),
                    ],
                  ),
      ),
    );
  }

  // ==========================================
  // SCREEN 0: EMPTY STATE
  // ==========================================
  Widget _buildEmptyStateScreen() {
    return Column(
      children: [
        _buildStatisticCard(onAddPressed: _navigateToAddProduct),
        _buildSearchAndFilterRow(),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: const BoxDecoration(
                  color: Color(0xFFE8F5E9),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Icon(Icons.shopping_bag_outlined,
                          size: 60, color: Colors.grey[700]),
                      Positioned(
                        bottom: 15,
                        right: 15,
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: const BoxDecoration(
                              color: Colors.white, shape: BoxShape.circle),
                          child: const Icon(Icons.cancel,
                              color: Colors.red, size: 22),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                "Tidak ada produk",
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.black.withOpacity(0.8)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ==========================================
  // SCREEN 1: SUCCESS STATE
  // ==========================================
  Widget _buildSuccessScreen() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(),
          Container(
            width: 140,
            height: 140,
            decoration: const BoxDecoration(
              color: Color(0xFF5BB76A),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check, size: 70, color: Colors.white),
          ),
          const SizedBox(height: 32),
          const Text("Berhasil diTambahkan",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text(
            "Yey! Produk barumu sudah berhasil dipajang.\nSiap-siap tunggu orderan masuk, ya!",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey.shade600, height: 1.5),
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _navigateToList,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5BB76A),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text("Kembali ke katalog",
                  style: TextStyle(color: Colors.white,
                      fontWeight: FontWeight.bold)),
            ),
          )
        ],
      ),
    );
  }

  // ==========================================
  // SCREEN 2: PRODUCT LIST
  // ==========================================
  Widget _buildProductListScreen() {
    return Column(
      children: [
        _buildStatisticCard(isActive: true, onAddPressed: _navigateToAddProduct),
        _buildSearchAndFilterRow(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
          child: Row(
            children: [
              _buildTabButton("Semua", false),
              const SizedBox(width: 8),
              _buildTabButton("Aktif", true),
              const SizedBox(width: 8),
              _buildTabButton("Draft", false),
            ],
          ),
        ),
        Expanded(
          child: _products.isEmpty
              ? const Center(
                  child: Text(
                    "Belum ada produk",
                    style: TextStyle(color: Colors.grey),
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _fetchProducts,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _products.length,
                    itemBuilder: (context, index) {
                      final prod = _products[index];
                      return _buildProductCard(prod, index);
                    },
                  ),
                ),
        )
      ],
    );
  }

  // ==========================================
  // PRODUCT CARD WIDGET
  // ==========================================
  Widget _buildProductCard(Map<String, dynamic> prod, int index) {
    // Ambil data dari produk
    final String name = prod['name'] ?? 'Produk Tanpa Nama';
    final String productId = prod['product_id'] ?? prod['id'] ?? 'N/A';
    final double price = prod['price']?.toDouble() ?? 0.0;
    final String category = prod['category'] ?? 'Umum';
    final String conditionInfo = prod['condition_info'] ?? '';
    final String expiredAt = prod['expired_at'] ?? '';
    final double discount = prod['discount']?.toDouble() ?? 0.0;
    final String imageUrl = prod['image_url'] ?? '';
    final String status = prod['status'] ?? 'Active';
    final int stock = prod['stock'] ?? 0;

    // Format expired date
    String formattedExpired = expiredAt;
    try {
      if (expiredAt.isNotEmpty) {
        final date = DateTime.parse(expiredAt);
        formattedExpired = DateFormat('dd/MM/yyyy HH:mm').format(date);
      }
    } catch (_) {}

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 3))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(12)),
                  color: const Color(0xFFFFE0B2),
                  image: imageUrl.isNotEmpty
                      ? DecorationImage(
                          image: NetworkImage(imageUrl),
                          fit: BoxFit.cover,
                          onError: (exception, stackTrace) {
                            // 🔥 FIX: Gunakan onError sebagai ganti errorBuilder
                            print('Error loading image: $exception');
                          },
                        )
                      : null,
                ),
                child: imageUrl.isEmpty
                    ? const Center(
                        child: Icon(Icons.fastfood, size: 50, color: Colors.orange),
                      )
                    : null,
              ),
              // Status badge
              Positioned(
                top: 12,
                left: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: status == 'Active' ? Colors.green : Colors.grey,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    status,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              // Discount badge
              if (discount > 0)
                Positioned(
                  top: 12,
                  left: status == 'Active' ? 80 : 60,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      '${discount.toStringAsFixed(0)}% OFF',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              // Stock badge
              Positioned(
                top: 12,
                right: 50,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    'Stok: $stock',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: CircleAvatar(
                  backgroundColor: Colors.black.withOpacity(0.5),
                  radius: 16,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    icon: const Icon(Icons.more_horiz, color: Colors.white, size: 18),
                    onPressed: () {
                      showModalBottomSheet(
                        context: context,
                        builder: (context) {
                          return SafeArea(
                            child: Wrap(
                              children: [
                                ListTile(
                                  leading: const Icon(Icons.edit),
                                  title: const Text('Edit Produk'),
                                  onTap: () {
                                    Navigator.pop(context);
                                    // TODO: Navigate to edit product
                                  },
                                ),
                                ListTile(
                                  leading: const Icon(Icons.visibility_off),
                                  title: const Text('Nonaktifkan'),
                                  onTap: () {
                                    Navigator.pop(context);
                                    // TODO: Nonaktifkan produk
                                  },
                                ),
                                ListTile(
                                  leading: const Icon(Icons.delete, color: Colors.red),
                                  title: const Text('Hapus', style: TextStyle(color: Colors.red)),
                                  onTap: () {
                                    Navigator.pop(context);
                                    _deleteProduct(productId, index);
                                  },
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8F5E9),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.eco, size: 12, color: Colors.green),
                          Text(
                            " 0 kg CO₂",
                            style: TextStyle(fontSize: 10, color: Colors.green),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'ID: $productId',
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
                ),
                if (category.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    'Kategori: $category',
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                  ),
                ],
                if (conditionInfo.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    conditionInfo,
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                if (formattedExpired.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    'Kadaluarsa: $formattedExpired',
                    style: TextStyle(color: Colors.red.shade300, fontSize: 11),
                  ),
                ],
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      NumberFormat.currency(
                        locale: 'id_ID',
                        symbol: 'Rp ',
                        decimalDigits: 0,
                      ).format(price),
                      style: const TextStyle(
                        color: Color(0xFF5BB76A),
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    if (discount > 0)
                      Text(
                        'Diskon ${discount.toStringAsFixed(0)}%',
                        style: const TextStyle(
                          color: Colors.red,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // REUSABLE SUB-COMPONENTS
  // ==========================================

  Widget _buildStatisticCard({bool isActive = false, required VoidCallback onAddPressed}) {
    final totalProducts = _products.length;
    final activeProducts = _products.where((p) => p['status'] == 'Active').length;
    final totalRevenue = _products.fold<double>(0, (sum, p) => sum + (p['price']?.toDouble() ?? 0));

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Produk Statistik",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF5BB76A).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '$totalProducts Produk',
                  style: const TextStyle(
                    color: Color(0xFF5BB76A),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          const Text(
            "produk Anda membantu menjaga lingkungan.",
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: totalProducts == 0 ? null : () {},
                  icon: const Icon(Icons.download, size: 18, color: Colors.grey),
                  label: const Text(
                    "Download",
                    style: TextStyle(color: Colors.black87),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.grey.shade300),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: onAddPressed,
                  icon: const Icon(Icons.add, size: 18, color: Colors.white),
                  label: const Text(
                    "Tambah",
                    style: TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5BB76A),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    elevation: 0,
                  ),
                ),
              ),
            ],
          ),
          if (isActive && _products.isNotEmpty) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                _buildStatSubItem(
                  "Total Produk", 
                  totalProducts.toString(), 
                  totalProducts > 0 ? "${((activeProducts / totalProducts) * 100).toStringAsFixed(0)}%" : "0%"
                ),
                const SizedBox(width: 12),
                _buildStatSubItem(
                  "Pendapatan", 
                  NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0).format(totalRevenue),
                  "100%"
                ),
              ],
            )
          ]
        ],
      ),
    );
  }

  Widget _buildStatSubItem(String title, String value, String percent) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFF8F9FA),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    "▲ $percent",
                    style: const TextStyle(
                      fontSize: 9,
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              ],
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchAndFilterRow() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              onChanged: (query) {
                // TODO: Implement search
              },
              decoration: InputDecoration(
                hintText: "Cari produk anda",
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                fillColor: Colors.white,
                filled: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8)
            ),
            child: const Icon(Icons.tune, color: Colors.grey),
          )
        ],
      ),
    );
  }

  Widget _buildTabButton(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF5BB76A) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
            color: isSelected ? Colors.transparent : Colors.grey.shade300),
      ),
      child: Text(label,
          style: TextStyle(
              color: isSelected
                  ? Colors.white
                  : Colors.black.withOpacity(0.8),
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
    );
  }
}