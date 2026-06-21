import 'package:flutter/material.dart';

class CustomBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final Color activeColor = const Color(0xFF004814);
  final Color inactiveColor = const Color(0xFF40493E);
  
  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Colors.black12, width: 0.5)),
        color: Colors.white,
      ),
      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 8), // Lebih kecil
      height: 76, // Height lebih kecil
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(0, Icons.dashboard, 'Beranda', 'assets/images/highlight.png'),
          _buildNavItem(1, Icons.shopping_cart_outlined, 'Pesanan', 'assets/images/highlight.png'),
          _buildNavItem(2, Icons.archive_outlined, 'Produk', 'assets/images/highlight.png'),
          _buildNavItem(3, Icons.bar_chart_outlined, 'Laporan', 'assets/images/highlight.png'),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label, String backgroundImagePath) {
    bool isSelected = currentIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon dengan background image highlight
              Container(
                width: 36, // Lebih kecil
                height: 36, // Lebih kecil
                decoration: BoxDecoration(
                  image: isSelected
                      ? DecorationImage(
                          image: AssetImage(backgroundImagePath),
                          fit: BoxFit.contain,
                        )
                      : null,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Icon(
                    icon,
                    color: isSelected ? activeColor : inactiveColor,
                    size: 18, // Lebih kecil
                  ),
                ),
              ),
              const SizedBox(height: 1), // Lebih kecil
              Text(
                label,
                style: TextStyle(
                  fontSize: 9, // Lebih kecil
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
              if (isSelected)
                Container(
                  margin: const EdgeInsets.only(top: 1),
                  width: 14,
                  height: 2,
                )
              else
                const SizedBox(height: 2),
            ],
          ),
        ),
      ),
    );
  }
}