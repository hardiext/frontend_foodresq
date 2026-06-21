import 'package:flutter/material.dart';
import 'package:warungly/model/order.model.dart';


class OrderDetailScreen extends StatelessWidget {
  final OrderItem order;

  const OrderDetailScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(order.id, style: const TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Status
                  Text('Status Pesanan: ${order.status}', style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),

                  // Informasi Pelanggan
                  const Text('Informasi Pelanggan', style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.orange[100],
                          child: Text(order.customerName.substring(0, 2).toUpperCase(), style: const TextStyle(color: Colors.orange)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(order.customerName, style: const TextStyle(fontWeight: FontWeight.bold)),
                              Text(order.phone, style: const TextStyle(color: Colors.grey)),
                              const SizedBox(height: 4),
                              Text(order.address, style: const TextStyle(color: Colors.grey, fontSize: 13)),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Rincian Produk
                  const Text('Rincian Produk', style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                    child: Row(
                      children: [
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.fastfood, color: Colors.orange),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(order.productName, style: const TextStyle(fontWeight: FontWeight.bold)),
                              Text('${order.qty}x Rp ${order.price}', style: const TextStyle(color: Colors.grey)),
                            ],
                          ),
                        ),
                        Text('Rp ${order.price * order.qty}', style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold))
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Ringkasan Pembayaran
                  const Text('Ringkasan Pembayaran', style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                    child: Column(
                      children: [
                        _buildRowPrice('Subtotal', 'Rp ${order.price * order.qty}'),
                        _buildRowPrice('Biaya Pengiriman', 'Rp ${order.shippingFee}'),
                        _buildRowPrice('Diskon Voucher', '-Rp 0', isDiscount: true),
                        const Divider(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Total Bayar', style: TextStyle(fontWeight: FontWeight.bold)),
                            Text('Rp ${order.totalPrice}', style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 16)),
                          ],
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Tombol Aksi di Bagian Bawah (Hanya muncul jika statusnya masih 'Baru')
          if (order.status == 'Baru')
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                      onPressed: () {
                        // Kembali ke halaman sebelumnya dan bawa status baru
                        Navigator.pop(context, 'Diproses');
                      },
                      child: const Text('Terima Pesanan', style: TextStyle(color: Colors.white, fontSize: 16)),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(side: const BorderSide(color: Colors.red)),
                      onPressed: () {
                        // Kembali ke halaman sebelumnya dan bawa status ditolak
                        Navigator.pop(context, 'Ditolak');
                      },
                      child: const Text('Tolak Pesanan', style: TextStyle(color: Colors.red, fontSize: 16)),
                    ),
                  ),
                ],
              ),
            )
        ],
      ),
    );
  }

  Widget _buildRowPrice(String label, String price, {bool isDiscount = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(price, style: TextStyle(color: isDiscount ? Colors.red : Colors.black)),
        ],
      ),
    );
  }
}