class Product {
  final String id;
  final String name;
  final String category;
  final double originalPrice;
  final double discount;
  final double sellingPrice;
  final int totalSales;
  final String imageUrl;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.originalPrice,
    required this.discount,
    required this.sellingPrice,
    required this.totalSales,
    required this.imageUrl,
  });
}