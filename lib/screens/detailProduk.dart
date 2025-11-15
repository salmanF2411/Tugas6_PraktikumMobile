import 'package:flutter/material.dart';

class DetailProduk extends StatelessWidget {
  final Map<String, String> product;

  const DetailProduk({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product['nama'] ?? 'Detail Produk'),
        backgroundColor: Colors.grey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              product['gambar'] ?? 'Gambar tidak ada',
              width: double.infinity,
              height: 500,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 16),
            Center(
              child: Text(
                product['nama'] ?? 'Nama tidak ada',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 8),
            Center(
              child: Text(
                product['deskripsi'] ?? 'Deskripsi tidak ada',
                style: TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 8),
            Center(
              child: Text(
                product['harga'] ?? 'Harga tidak ada',
                style: TextStyle(fontSize: 20, color: Colors.green),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
