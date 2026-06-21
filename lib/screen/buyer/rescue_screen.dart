import 'package:flutter/material.dart';

class RescueScreens extends StatelessWidget {
  const RescueScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> topProducts = [
      {
        'name': 'Burger Bangor Chess',
        'location': 'Jl. Sudirman no. 5',
        'rating': '4.2',
        'reviews': '100+',
        'co2': 'Hemat 1,1 kg CO₂',
        'discount': '40% off',
        'time': '20:00-21:00',
        'price': 'IDR 35.450',
        'image': 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=500',
      },
      {
        'name': 'Burger Bangor Chess',
        'location': 'Jl. Sudirman no. 5',
        'rating': '4.2',
        'reviews': '100+',
        'co2': 'Hemat 1,1 kg CO₂',
        'discount': '40% off',
        'time': '20:00-21:00',
        'price': 'IDR 35.450',
        'image': 'https://images.unsplash.com/photo-1550547660-d9450f859349?w=500',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Rescue', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: const Color(0xFFF3F9F5), borderRadius: BorderRadius.circular(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text('Progress Tersimpan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black87)),
                            SizedBox(height: 4),
                            Text('Dampak yang kamu berikan bulan ini', style: TextStyle(color: Colors.grey, fontSize: 12)),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(color: Color(0xFF8EDCA4), shape: BoxShape.circle),
                        child: const Icon(Icons.eco, color: Colors.white, size: 20),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      RichText(
                        text: const TextSpan(
                          children: [
                            TextSpan(text: '4.2 ', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black)),
                            TextSpan(text: 'kg CO2 Saved', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black87)),
                          ],
                        ),
                      ),
                      const Text('Goal: 6 kg', style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.w500)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: const LinearProgressIndicator(
                      value: 4.2 / 6.0,
                      minHeight: 8,
                      backgroundColor: Color(0xFFE2E2E2),
                      valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF5BB76A)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: const Color(0xFFF7F9F6), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade200)),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: const BoxDecoration(color: Color(0xFFFCE8E6), shape: BoxShape.circle),
                    child: const Icon(Icons.local_fire_department, color: Colors.redAccent, size: 24),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('7 Day Streak', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.black87)),
                        SizedBox(height: 2),
                        Text('Kamu telah menyelamatkan makanan selama 7 hari berturut-turut!', style: TextStyle(color: Colors.black54, fontSize: 11, height: 1.3)),
                      ],
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 30),
            const Text('Pilihan teratas untukmu', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black)),
            const SizedBox(height: 12),
            SizedBox(
              height: 260,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: topProducts.length,
                itemBuilder: (context, index) {
                  final item = topProducts[index];
                  return Container(
                    width: 185,
                    margin: const EdgeInsets.only(right: 14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade100),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 6, offset: const Offset(0, 3))],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                              child: Image.network(item['image'], height: 110, width: double.infinity, fit: BoxFit.cover),
                            ),
                            Positioned(
                              left: 8,
                              bottom: 8,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.9), borderRadius: BorderRadius.circular(20)),
                                child: Row(
                                  children: [
                                    const Icon(Icons.eco, color: Colors.green, size: 10),
                                    const SizedBox(width: 2),
                                    Text(item['co2'], style: const TextStyle(fontSize: 8, fontWeight: FontWeight.bold, color: Colors.black)),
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
                                child: const Icon(Icons.favorite, color: Color(0xFF5BB76A), size: 14),
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.location_on_outlined, color: Colors.grey, size: 12),
                                  const SizedBox(width: 2),
                                  Expanded(child: Text(item['location'], style: const TextStyle(color: Colors.grey, fontSize: 10), overflow: TextOverflow.ellipsis)),
                                  const Icon(Icons.star, color: Colors.orange, size: 12),
                                  const SizedBox(width: 2),
                                  Text(item['rating'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10)),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(item['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13), maxLines: 1, overflow: TextOverflow.ellipsis),
                              const SizedBox(height: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(color: Colors.red.shade50, borderRadius: BorderRadius.circular(4)),
                                child: Text(item['discount'], style: const TextStyle(color: Colors.red, fontSize: 9, fontWeight: FontWeight.bold)),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(children: [const Icon(Icons.access_time, color: Colors.grey, size: 12), const SizedBox(width: 2), Text(item['time'], style: const TextStyle(color: Colors.grey, fontSize: 9))]),
                                  Text(item['price'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Color(0xFF634E42))),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}