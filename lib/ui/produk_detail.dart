import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:belajar_flutter/models/mproduk.dart';
import 'package:belajar_flutter/models/api.dart';
import 'package:belajar_flutter/ui/produk_page.dart';
import 'package:belajar_flutter/ui/produk_form.dart';

class ProdukDetail extends StatelessWidget {
  final Mproduk produk;
  const ProdukDetail({super.key, required this.produk});

  void konfirmasiHapus(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Hapus Data"),
        content: const Text("Apakah Anda yakin ingin menghapus produk ini?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Batal")),
          TextButton(
            onPressed: () async {
              final response = await http.post(
                Uri.parse(BaseUrl.delete),
                body: {"id": produk.id},
              );
              if (response.statusCode == 200) {
                if (!context.mounted) return;
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const ProdukPage()),
                  (route) => false,
                );
              }
            },
            child: const Text("Hapus", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Produk')),
      body: SingleChildScrollView( 
        child: Column(
          children: [
            Container(
              height: 250,
              width: double.infinity,
              decoration: BoxDecoration(color: Colors.grey[300]),
              child: produk.gambar != null && produk.gambar!.isNotEmpty
                  ? Image.network(
                      "${BaseUrl.imagePath}${produk.gambar}",
                      fit: BoxFit.cover,
                      errorBuilder: (c, e, s) => const Icon(Icons.broken_image, size: 50),
                    )
                  : const Icon(Icons.image, size: 100),
            ),
            // ------------------------------------------
            const SizedBox(height: 10),
            ListTile(
              leading: const Icon(Icons.shopping_bag),
              title: const Text("Nama Produk"),
              subtitle: Text(produk.namaElektro, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            ListTile(
              leading: const Icon(Icons.inventory),
              title: const Text("Stok"),
              subtitle: Text(produk.kodeElektro),
            ),
            ListTile(
              leading: const Icon(Icons.payments),
              title: const Text("Harga"),
              subtitle: Text("Rp ${produk.harga}"),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => ProdukForm(produk: produk))),
                  icon: const Icon(Icons.edit),
                  label: const Text("EDIT"),
                ),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  onPressed: () => konfirmasiHapus(context),
                  icon: const Icon(Icons.delete),
                  label: const Text("HAPUS"),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}