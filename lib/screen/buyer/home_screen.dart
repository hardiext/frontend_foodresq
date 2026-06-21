import 'package:flutter/material.dart';
import 'package:warungly/screen/buyer/category_screen.dart';
import 'package:warungly/screen/buyer/detail_food_screen.dart';
import 'package:warungly/screen/buyer/order_screen.dart';
import 'package:warungly/screen/buyer/profileScreen.dart';
import 'package:warungly/screen/buyer/rescue_screen.dart';
import 'package:warungly/widget/nav_bottom_buyer.dart';

class UserHomeScreen extends StatefulWidget {
  const UserHomeScreen({super.key});

  @override
  State<UserHomeScreen> createState() => _UserHomeScreenState();
}

class _UserHomeScreenState extends State<UserHomeScreen> {
  int _currentNavbarIndex = 0;

  final List<Widget> _pages = [
    const BuyerHomeContent(),
    const RescueScreens(),
    const BuyerOrderScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentNavbarIndex],
      bottomNavigationBar: BuyerBottomNav(
        currentIndex: _currentNavbarIndex,
        onTap: (index) {
          setState(() => _currentNavbarIndex = index);
        },
      ),
    );
  }
}

class BuyerHomeContent extends StatefulWidget {
  const BuyerHomeContent({super.key});

  @override
  State<BuyerHomeContent> createState() => _BuyerHomeContentState();
}

class _BuyerHomeContentState extends State<BuyerHomeContent> {
  int _currentBannerIndex = 0;

  final List<Map<String, dynamic>> _categories = [
    {
      'name': 'Cepat saji',
      'image': '🍔',
      'banner': 'https://images.unsplash.com/photo-1610614819513-58e34989848b?w=800',
      'items': [
        {'name': 'Cheesy Smash Burger Combo', 'price': 'Rp22k', 'co2': '1.1', 'time': '20:00 - 21:00', 'distance': '1.2 km', 'stock': '2', 'image': 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400'},
        {'name': 'Crispy Chicken & Fries', 'price': 'Rp18k', 'co2': '0.9', 'time': '19:30 - 21:00', 'distance': '2.1 km', 'stock': '4', 'image': 'https://images.unsplash.com/photo-1562967914-608f82629710?w=400'},
      ]
    },
    {
      'name': 'Cemilan',
      'image': '🍿',
      'banner': 'https://images.unsplash.com/photo-1599487488170-d11ec9c172f0?w=800',
      'items': [
        {'name': 'Kentang Goreng Jumbo Crispy', 'price': 'Rp12k', 'co2': '0.4', 'time': '17:00 - 20:00', 'distance': '0.8 km', 'stock': '5', 'image': 'https://images.unsplash.com/photo-1573080496219-bb080dd4f877?w=400'},
        {'name': 'Cireng Isi Ayam Suwir Pedas', 'price': 'Rp10k', 'co2': '0.3', 'time': '16:00 - 19:00', 'distance': '1.5 km', 'stock': '3', 'image': 'https://images.unsplash.com/photo-1626132647523-66f5bf380027?w=400'},
      ]
    },
    {
      'name': 'Minuman',
      'image': '🍹',
      'banner': 'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?w=800',
      'items': [
        {'name': 'Iced Matcha Latte Oatmilk', 'price': 'Rp18k', 'co2': '0.6', 'time': '10:00 - 21:00', 'distance': '1.1 km', 'stock': '4', 'image': 'https://images.unsplash.com/photo-1536256263959-770b48d82b0a?w=400'},
        {'name': 'Brown Sugar Boba Milk Tea', 'price': 'Rp15k', 'co2': '0.5', 'time': '12:00 - 20:00', 'distance': '2.0 km', 'stock': '2', 'image': 'https://images.unsplash.com/photo-1541658016709-82535e94bc69?w=400'},
      ]
    },
    {
      'name': 'Roti & Kue',
      'image': '🥐',
      'banner': 'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=800',
      'items': [
        {'name': 'Croissant Almond Butter', 'price': 'Rp25k', 'co2': '0.8', 'time': '08:00 - 18:00', 'distance': '0.5 km', 'stock': '3', 'image': 'https://images.unsplash.com/photo-1555507036-ab1f4038808a?w=400'},
        {'name': 'Chocochip Soft Cookies', 'price': 'Rp14k', 'co2': '0.4', 'time': '09:00 - 19:00', 'distance': '1.7 km', 'stock': '7', 'image': 'https://images.unsplash.com/photo-1499636136210-6f4ee915583e?w=400'},
      ]
    },
    {
      'name': 'Lainnya',
      'image': '📱',
      'banner': 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=800',
      'items': []
    },
  ];

  final List<Map<String, dynamic>> _topProducts = [
    {'name': 'Smash Burger Premium', 'location': 'Jl. Sudirman no. 5', 'rating': '4.8', 'reviews': '100+', 'co2': 'Hemat 1,1 kg CO₂', 'image': 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=500'},
    {'name': 'Cheese Burger Combo', 'location': 'Jl. Sudirman no. 5', 'rating': '4.7', 'reviews': '80+', 'co2': 'Hemat 1,1 kg CO₂', 'image': 'https://images.unsplash.com/photo-1550547660-d9450f859349?w=500'},
  ];

  void _navigateToDetailFromHome(Map<String, dynamic> item) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailFoodScreen(
          foodItem: {
            'name': item['name'] ?? 'Nama Produk',
            'price': '35000',
            'originalPrice': '45000',
            'discount': '10000',
            'restaurant': 'Warung Makan',
            'description': 'Nikmati makanan lezat ini sambil mengurangi limbah makanan.',
            'address': 'Jl. Contoh No. 123',
            'image': item['image'] ?? 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=800',
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF8EDCA4), Color(0xFFE8F5EC), Colors.white],
                stops: [0.0, 0.7, 1.0],
              ),
            ),
            padding: const EdgeInsets.fromLTRB(20, 50, 20, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const CircleAvatar(radius: 24, backgroundImage: NetworkImage('https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=200')),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: const [Icon(Icons.location_on, size: 14, color: Colors.grey), SizedBox(width: 4), Text('Delivery Location', style: TextStyle(color: Colors.grey, fontSize: 12))]),
                        Row(children: const [Text('Jl. Jendral Sudirman', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)), Icon(Icons.keyboard_arrow_down, size: 18)]),
                      ],
                    ),
                    const Spacer(),
                    Container(
                      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))]),
                      child: IconButton(icon: const Icon(Icons.notifications_none_outlined, color: Colors.black), onPressed: () {}),
                    )
                  ],
                ),
                const SizedBox(height: 24),
                RichText(
                  text: const TextSpan(
                    style: TextStyle(fontSize: 24, color: Colors.black),
                    children: [
                      TextSpan(text: 'Hi Hardiek, ', style: TextStyle(fontWeight: FontWeight.bold)),
                      TextSpan(text: 'Selamatkan\nMakanan Hari Ini', style: TextStyle(color: Colors.black87)),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 3))]),
                        child: const TextField(
                          decoration: InputDecoration(
                            hintText: 'Cari makanan surplus di dekatmu...',
                            prefixIcon: Icon(Icons.search, color: Colors.grey),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(vertical: 14),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      height: 48,
                      width: 48,
                      decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, border: Border.all(color: Colors.grey.shade300)),
                      child: const Icon(Icons.map_outlined, color: Colors.black54),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              width: double.infinity,
              height: 170,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: const DecorationImage(image: NetworkImage('https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=600'), fit: BoxFit.cover),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(colors: [Colors.black.withValues(alpha: 0.6), Colors.transparent], begin: Alignment.bottomCenter, end: Alignment.topCenter),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(color: const Color(0xFF5BB76A), borderRadius: BorderRadius.circular(6)),
                      child: const Text('ECO-CAMPAIGN', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(height: 6),
                    const Text('Save food,\nsave money', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold, height: 1.1)),
                    const SizedBox(height: 4),
                    const Text('Up to 70% off premium surplus', style: TextStyle(color: Colors.white70, fontSize: 12)),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(4, (index) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: _currentBannerIndex == index ? 16 : 6,
                height: 6,
                decoration: BoxDecoration(
                  color: _currentBannerIndex == index ? const Color(0xFF5BB76A) : Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(3),
                ),
              );
            }),
          ),
          const SizedBox(height: 24),
          const Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Text('Makanan Tersedia', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
          const SizedBox(height: 12),
          SizedBox(
            height: 100,
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final category = _categories[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: GestureDetector(
                    onTap: () {
                      if (category['items'] != null && (category['items'] as List).isNotEmpty) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => FoodCategoryScreens(
                              categoryTitle: category['name']!,
                              headerImageUrl: category['banner']!,
                              foodItems: List<Map<String, dynamic>>.from(category['items']),
                            ),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Halaman kategori ${category['name']} belum tersedia'), duration: const Duration(seconds: 1)),
                        );
                      }
                    },
                    child: Column(
                      children: [
                        Container(width: 60, height: 60, decoration: BoxDecoration(color: Colors.grey.shade100, shape: BoxShape.circle), alignment: Alignment.center, child: Text(category['image']!, style: const TextStyle(fontSize: 28))),
                        const SizedBox(height: 6),
                        Text(category['name']!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Text('Pilihan teratas untukmu', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
          const SizedBox(height: 12),
          SizedBox(
            height: 240,
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: _topProducts.length,
              itemBuilder: (context, index) {
                final item = _topProducts[index];
                return GestureDetector(
                  onTap: () => _navigateToDetailFromHome(item),
                  child: Container(
                    width: 200,
                    margin: const EdgeInsets.only(right: 14),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                              child: Image.network(item['image'], height: 120, width: double.infinity, fit: BoxFit.cover),
                            ),
                            Positioned(
                              left: 8,
                              bottom: 8,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.9), borderRadius: BorderRadius.circular(20)),
                                child: Row(
                                  children: [
                                    const Icon(Icons.eco, color: Colors.green, size: 12),
                                    const SizedBox(width: 4),
                                    Text(item['co2'], style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.black)),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              right: 8,
                              top: 8,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                                child: const Icon(Icons.favorite, color: Color(0xFF5BB76A), size: 16),
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14), maxLines: 1, overflow: TextOverflow.ellipsis),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(Icons.location_on_outlined, color: Colors.grey, size: 12),
                                  const SizedBox(width: 2),
                                  Text(item['location'], style: const TextStyle(color: Colors.grey, fontSize: 11)),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  const Icon(Icons.star, color: Colors.orange, size: 14),
                                  const SizedBox(width: 2),
                                  Text('${item['rating']} (${item['reviews']})', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11)),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}