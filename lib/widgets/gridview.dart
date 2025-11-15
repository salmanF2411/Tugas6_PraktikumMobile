import 'package:flutter/material.dart';
import 'package:pertemuan6/models/produk_model.dart';
import 'package:pertemuan6/screens/detailProduk.dart';

Widget buildGridView() {
  Produk data = Produk();
  return GridView.builder(
    padding: const EdgeInsets.all(10),
    itemCount: data.produkData.length,
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 5,
    ),
    itemBuilder: (context, index) {
      final item = data.produkData[index];
      return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailProduk(product: item),
            ),
          );
        },
        child: Card(
          // margin: EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Image.network(
                  item['gambar'] ?? '',
                  // fit: BoxFit.cover,
                  height: 100,
                ),
              ),
              Text(
                item['nama'] ?? 'nama tidak ada',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    },
  );
}
