class OrderItem {
  final String id;
  final String customerName;
  final String phone;
  final String address;
  final String time;
  final String productName;
  final int qty;
  final int price;
  final int shippingFee;
  String status; // 'Baru', 'Diproses', 'Selesai', 'Ditolak'

  OrderItem({
    required this.id,
    required this.customerName,
    required this.phone,
    required this.address,
    required this.time,
    required this.productName,
    required this.qty,
    required this.price,
    required this.shippingFee,
    required this.status,
  });

  int get totalPrice => (price * qty) + shippingFee;
}