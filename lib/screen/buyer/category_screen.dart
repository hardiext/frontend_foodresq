import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:warungly/screen/buyer/detail_food_screen.dart';

class FoodCategoryScreens extends StatefulWidget {
  final String categoryTitle;
  final String headerImageUrl;
  final List<Map<String, dynamic>> foodItems;

  const FoodCategoryScreens({
    super.key,
    required this.categoryTitle,
    required this.headerImageUrl,
    required this.foodItems,
  });

  @override
  State<FoodCategoryScreens> createState() => _FoodCategoryScreenState();
}

class _FoodCategoryScreenState extends State<FoodCategoryScreens> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            elevation: 0,
            backgroundColor: const Color(0xFF5BB76A),
            titleSpacing: 0,
            leading: Padding(
              padding: const EdgeInsets.only(left: 12),
              child: IconButton(
                icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 22),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: false,
              titlePadding: const EdgeInsets.only(left: 56, bottom: 14, right: 20),
              collapseMode: CollapseMode.pin,
              title: Text(
                widget.categoryTitle,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  shadows: [Shadow(color: Colors.black45, blurRadius: 4, offset: Offset(0, 2))],
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(widget.headerImageUrl, fit: BoxFit.cover),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.black.withValues(alpha: 0.1), Colors.black.withValues(alpha: 0.6)],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Nikmati makanan enak sambil kurangi limbah', style: TextStyle(color: Colors.grey, fontSize: 14)),
                  const SizedBox(height: 16),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    child: Row(
                      children: [
                        _buildFilterChip(Icons.format_list_bulleted, 'Terdekat'),
                        _buildFilterChip(Icons.star_outline, 'Rating Terbaik'),
                        _buildFilterChip(Icons.access_time, 'Segera Berakhir'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                ],
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final item = widget.foodItems[index];
                return _buildFoodItemCard(item);
              },
              childCount: widget.foodItems.length,
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 30)),
        ],
      ),
    );
  }

  Widget _buildFilterChip(IconData icon, String label) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.black87),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.black87)),
        ],
      ),
    );
  }

  Widget _buildFoodItemCard(Map<String, dynamic> item) {
    return GestureDetector(
      onTap: () => _navigateToDetail(item),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  item['image'] ?? '',
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(width: 100, height: 100, color: Colors.grey.shade200, child: const Icon(Icons.fastfood, color: Colors.grey));
                  },
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                            decoration: BoxDecoration(color: const Color(0xFFE8F5EC), borderRadius: BorderRadius.circular(6)),
                            child: Row(
                              children: [
                                const Icon(Icons.eco, color: Color(0xFF5BB76A), size: 12),
                                const SizedBox(width: 4),
                                Text('${item['co2']} kg CO₂ hemat', style: const TextStyle(color: Color(0xFF5BB76A), fontSize: 9, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                          Text(item['price'] ?? 'Rp0', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black87)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(item['name'] ?? 'Nama Produk', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.black54), maxLines: 1, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          const Icon(Icons.access_time, size: 12, color: Colors.grey),
                          const SizedBox(width: 4),
                          Text(item['time'] ?? '--:--', style: const TextStyle(color: Colors.grey, fontSize: 11)),
                          const SizedBox(width: 8),
                          const Icon(Icons.location_on_outlined, size: 12, color: Colors.grey),
                          const SizedBox(width: 2),
                          Text(item['distance'] ?? '0 km', style: const TextStyle(color: Colors.grey, fontSize: 11)),
                          const Spacer(),
                          Text('${item['stock']} tersisa', style: const TextStyle(color: Colors.orange, fontSize: 11, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateToDetail(Map<String, dynamic> item) {
    String price = item['price'] ?? '22000';
    String cleanPrice = price.replaceAll('Rp', '').replaceAll('k', '000').trim();
    double priceValue = double.tryParse(cleanPrice) ?? 22000;
    double discountValue = priceValue * 0.2;
    double originalPrice = priceValue + discountValue;
    
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailFoodScreen(
          foodItem: {
            'name': item['name'] ?? 'Nama Produk',
            'price': cleanPrice,
            'originalPrice': originalPrice.toStringAsFixed(0),
            'discount': discountValue.toStringAsFixed(0),
            'restaurant': 'Warung Makan',
            'description': 'Nikmati makanan lezat ini sambil mengurangi limbah makanan.',
            'address': 'Jl. Contoh No. 123',
            'image': item['image'] ?? 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=800',
          },
        ),
      ),
    );
  }
}