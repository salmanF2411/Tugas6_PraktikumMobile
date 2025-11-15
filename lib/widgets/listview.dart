import 'package:flutter/material.dart';
import 'package:pertemuan6/models/produk_model.dart';
import 'package:pertemuan6/screens/detailProduk.dart';

Widget buildListView() {
  Produk data = Produk();
  return ListView.builder(
    itemCount: data.produkData.length,
    itemBuilder: (context, index) {
      final item = data.produkData[index];
      return Card(
        margin: EdgeInsets.all(10),
        child: ListTile(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailProduk(product: item),
              ),
            );
          },
          leading: Image.network(
            item['gambar'] ?? 'gambar tidak ada', // bisa tanda seru !
            width: 100,
            height: 100,
            // fit: BoxFit.cover,
          ),
          title: Text(item['nama'] ?? 'nama tidak ada'),
        ),
      );
    },
  );
}
