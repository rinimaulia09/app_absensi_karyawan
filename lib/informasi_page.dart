import 'package:flutter/material.dart';

class InformasiPage extends StatelessWidget {
  const InformasiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Informasi'),
        backgroundColor: const Color(0xFF005BBB),
        foregroundColor: Colors.white, // <-- teks menjadi putih
      ),
      body: const Center(
        child: Text(
          'Halaman Informasi',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
