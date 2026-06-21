import 'package:flutter/material.dart';
import 'package:warungly/screen/buyer/detail_food_screen.dart';

class BuyerOrderScreen extends StatefulWidget {
  const BuyerOrderScreen({super.key});

  @override
  State<BuyerOrderScreen> createState() => _BuyerOrderScreenState();
}

class _BuyerOrderScreenState extends State<BuyerOrderScreen> {
  bool _isActiveOrders = true;
  int _rating = 0;

  final List<Map<String, dynamic>> _activeOrders = [
    {
      'id': '#162432',
      'name': 'Golden Crust Cheese Pizza',
      'price': 'Rp. 98.000',
      'items': '03 Items',
      'status': 'Sedang Dimasak',
      'image': 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=200',
      'time': '12:30',
      'date': '29 JAN',
      'restaurant': 'Pizza House',
      'address': 'Jl. Slamet Riyadi No. 12, Solo',
      'description': 'Nikmati perpaduan sempurna dari 5 jenis keju premium di atas adonan tipis renyah.',
      'originalPrice': '98.000',
      'discount': '19.600',
    },
    {
      'id': '#162433',
      'name': 'Spicy Chicken Burger',
      'price': 'Rp. 65.000',
      'items': '02 Items',
      'status': 'Siap Diambil',
      'image': 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=200',
      'time': '13:15',
      'date': '29 JAN',
      'restaurant': 'Burger House',
      'address': 'Jl. Ahmad Yani No. 5, Solo',
      'description': 'Burger ayam pedas dengan saus spesial dan keju leleh.',
      'originalPrice': '85.000',
      'discount': '20.000',
    },
  ];

  final List<Map<String, dynamic>> _orderHistory = [
    {
      'id': '#162432',
      'name': 'Golden Crust Cheese Pizza',
      'price': 'Rp. 98.000',
      'items': '03 Items',
      'status': 'Selesai',
      'image': 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=200',
      'time': '12:30',
      'date': '29 JAN',
      'isRated': false,
      'restaurant': 'Pizza House',
      'address': 'Jl. Slamet Riyadi No. 12, Solo',
      'description': 'Nikmati perpaduan sempurna dari 5 jenis keju premium di atas adonan tipis renyah.',
      'originalPrice': '98.000',
      'discount': '19.600',
    },
    {
      'id': '#162433',
      'name': 'Spicy Chicken Burger',
      'price': 'Rp. 65.000',
      'items': '02 Items',
      'status': 'Dibatalkan',
      'image': 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=200',
      'time': '13:15',
      'date': '29 JAN',
      'isRated': true,
      'restaurant': 'Burger House',
      'address': 'Jl. Ahmad Yani No. 5, Solo',
      'description': 'Burger ayam pedas dengan saus spesial dan keju leleh.',
      'originalPrice': '85.000',
      'discount': '20.000',
    },
  ];

  void _navigateToDetail(Map<String, dynamic> order) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailFoodScreen(
          foodItem: {
            'name': order['name'],
            'price': order['price'].replaceAll('Rp. ', '').replaceAll('.', ''),
            'originalPrice': order['originalPrice'] ?? order['price'].replaceAll('Rp. ', '').replaceAll('.', ''),
            'discount': order['discount'] ?? '0',
            'restaurant': order['restaurant'] ?? 'Restaurant',
            'description': order['description'] ?? 'Nikmati makanan lezat ini.',
            'address': order['address'] ?? 'Jl. Contoh No. 123',
            'image': order['image'],
          },
        ),
      ),
    );
  }

  void _showCancelConfirmation(String orderId, String orderName) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Container(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  'Konfirmasi Pembatalan',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
                const SizedBox(height: 12),
                Text(
                  'Pesanan $orderName Anda (Order $orderId) akan dibatalkan. Tindakan ini tidak dapat dibatalkan.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade600, height: 1.5),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey.shade200,
                          foregroundColor: Colors.black87,
                          elevation: 0,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: const Text('Kembali', style: TextStyle(fontWeight: FontWeight.w600)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          _showCancelSuccess(orderId, orderName);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          elevation: 0,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: const Text('Batalkan Pesanan', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showCancelSuccess(String orderId, String orderName) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Container(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.green.shade50, shape: BoxShape.circle),
                  child: Icon(Icons.check_circle, color: Colors.green.shade700, size: 48),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Pesanan Berhasil Dibatalkan',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
                const SizedBox(height: 12),
                Text(
                  'Pesanan $orderName Anda (Order $orderId) telah berhasil dibatalkan.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade600, height: 1.5),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF5BB76A),
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text('Kembali ke Pesanan Saya', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showRatingBottomSheet(String orderId, String orderName) {
    setState(() => _rating = 0);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setStateModal) {
            return Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(2))),
                  const SizedBox(height: 20),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=200',
                      height: 80,
                      width: 80,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(height: 80, width: 80, color: Colors.grey.shade200, child: const Icon(Icons.fastfood, size: 40, color: Colors.grey));
                      },
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(orderName, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text('Bagaimana Pesanan Kamu', style: TextStyle(fontSize: 14, color: Colors.grey)),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) {
                      return GestureDetector(
                        onTap: () => setStateModal(() => _rating = index + 1),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Icon(
                            index < _rating ? Icons.star : Icons.star_border,
                            color: index < _rating ? Colors.amber : Colors.grey,
                            size: 40,
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _rating > 0
                          ? () {
                              Navigator.pop(context);
                              _showRatingSuccess();
                            }
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF5BB76A),
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        disabledBackgroundColor: Colors.grey.shade300,
                      ),
                      child: Text(
                        _rating > 0 ? 'Kirim Ulasan' : 'Berikan Rating',
                        style: TextStyle(color: _rating > 0 ? Colors.white : Colors.grey.shade600, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showRatingSuccess() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Container(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.green.shade50, shape: BoxShape.circle),
                  child: Icon(Icons.thumb_up_alt_rounded, color: Colors.green.shade700, size: 48),
                ),
                const SizedBox(height: 16),
                const Text('Terima Kasih!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87)),
                const SizedBox(height: 12),
                const Text(
                  'Ulasan Anda berhasil dikirim.\nPenilaian Anda membantu kami\nmeningkatkan kualitas pelayanan.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: Colors.grey, height: 1.5),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF5BB76A),
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text('OK', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Pesanan Saya', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _isActiveOrders = true),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: _isActiveOrders ? const Color(0xFF5BB76A) : Colors.grey.shade300, width: 2),
                        ),
                      ),
                      child: Text(
                        'Sedang Berlangsung',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: _isActiveOrders ? FontWeight.bold : FontWeight.normal,
                          color: _isActiveOrders ? const Color(0xFF5BB76A) : Colors.grey,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _isActiveOrders = false),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: !_isActiveOrders ? const Color(0xFF5BB76A) : Colors.grey.shade300, width: 2),
                        ),
                      ),
                      child: Text(
                        'Riwayat Pesanan',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: !_isActiveOrders ? FontWeight.bold : FontWeight.normal,
                          color: !_isActiveOrders ? const Color(0xFF5BB76A) : Colors.grey,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: _isActiveOrders ? _buildActiveOrders() : _buildOrderHistory(),
          ),
        ],
      ),
    );
  }

  Widget _buildActiveOrders() {
    if (_activeOrders.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shopping_bag_outlined, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text('Tidak ada pesanan berlangsung', style: TextStyle(fontSize: 16, color: Colors.grey)),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      itemCount: _activeOrders.length,
      itemBuilder: (context, index) {
        final order = _activeOrders[index];
        return GestureDetector(
          onTap: () => _navigateToDetail(order),
          child: Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: const Color(0xFFF4F7FA), borderRadius: BorderRadius.circular(16)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        order['image'],
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(width: 60, height: 60, color: Colors.grey.shade200, child: const Icon(Icons.fastfood, size: 30, color: Colors.grey));
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Makanan', style: TextStyle(fontSize: 10, color: Colors.grey.shade500, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 4),
                          Text(order['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black87), maxLines: 1, overflow: TextOverflow.ellipsis),
                          const SizedBox(height: 2),
                          Text('${order['id']}', style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Expanded(child: Text(order['price'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF5BB76A)), overflow: TextOverflow.ellipsis)),
                              const SizedBox(width: 4),
                              Text('| ${order['items']}', style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 14),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => _navigateToDetail(order),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF5BB76A),
                          side: const BorderSide(color: Color(0xFF5BB76A)),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                        ),
                        child: const Text('Detail Pesanan', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => _showCancelConfirmation(order['id'], order['name']),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          elevation: 0,
                        ),
                        child: const Text('Batalkan', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildOrderHistory() {
    if (_orderHistory.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.history, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text('Belum ada riwayat pesanan', style: TextStyle(fontSize: 16, color: Colors.grey)),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      itemCount: _orderHistory.length,
      itemBuilder: (context, index) {
        final order = _orderHistory[index];
        final isCompleted = order['status'] == 'Selesai';
        final isCancelled = order['status'] == 'Dibatalkan';
        
        return GestureDetector(
          onTap: () {
            if (isCompleted || isCancelled) {
              _navigateToDetail(order);
            }
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: const Color(0xFFF4F7FA), borderRadius: BorderRadius.circular(16)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        order['image'],
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(width: 60, height: 60, color: Colors.grey.shade200, child: const Icon(Icons.fastfood, size: 30, color: Colors.grey));
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isCancelled ? 'Makanan Dibatalkan' : 'Makanan Selesai',
                            style: TextStyle(fontSize: 10, color: isCancelled ? Colors.red : Colors.green.shade700, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Text(order['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black87), maxLines: 1, overflow: TextOverflow.ellipsis),
                          const SizedBox(height: 2),
                          Text('${order['id']}', style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Expanded(child: Text(order['price'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF5BB76A)), overflow: TextOverflow.ellipsis)),
                              const SizedBox(width: 4),
                              Expanded(child: Text('| ${order['date']}, ${order['time']} • ${order['items']}', style: TextStyle(fontSize: 11, color: Colors.grey.shade500), overflow: TextOverflow.ellipsis)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 14),
                  ],
                ),
                if (isCompleted && !isCancelled) ...[
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => _showRatingBottomSheet(order['id'], order['name']),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: order['isRated'] ? Colors.grey.shade300 : const Color(0xFF5BB76A),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        elevation: 0,
                      ),
                      child: Text(
                        order['isRated'] ? 'Sudah Dinilai' : 'Rating',
                        style: TextStyle(color: order['isRated'] ? Colors.grey.shade600 : Colors.white, fontWeight: FontWeight.w600, fontSize: 12),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}