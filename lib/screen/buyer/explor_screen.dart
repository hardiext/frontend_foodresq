import 'package:flutter/material.dart';

class BuyerExploreScreen extends StatelessWidget {
  const BuyerExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Jelajahi',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'Halaman Jelajahi',
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      ),
    );
  }
}