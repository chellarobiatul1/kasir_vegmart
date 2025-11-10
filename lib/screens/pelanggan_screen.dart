import 'package:flutter/material.dart';

class PelangganScreen extends StatelessWidget {
  const PelangganScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Data Pelanggan")),
      body: const Center(
        child: Text("Halaman Pelanggan"),
      ),
    );
  }
}
