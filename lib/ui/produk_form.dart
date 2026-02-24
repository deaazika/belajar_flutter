import 'dart:typed_data'; // Tambahkan ini
import 'package:flutter/foundation.dart'; // Tambahkan ini untuk kIsWeb
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:belajar_flutter/models/api.dart';
import 'package:belajar_flutter/models/mproduk.dart';
import 'package:belajar_flutter/ui/produk_page.dart';

class ProdukForm extends StatefulWidget {
  final Mproduk? produk;
  const ProdukForm({super.key, this.produk});

  @override
  State<ProdukForm> createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {
  final _kodeController = TextEditingController();
  final _namaController = TextEditingController();
  final _hargaController = TextEditingController();
  
  // PERBAIKAN: Gunakan Uint8List untuk Web
  Uint8List? _webImage; 
  XFile? _pickedFile;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.produk != null) {
      _kodeController.text = widget.produk!.kodeElektro;
      _namaController.text = widget.produk!.namaElektro;
      _hargaController.text = widget.produk!.harga;
    }
  }

  Future _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    
    if (image != null) {
      var f = await image.readAsBytes();
      setState(() {
        _webImage = f;
        _pickedFile = image;
      });
    }
  }

  Future simpanData() async {
    setState(() => _isLoading = true);
    String url = widget.produk == null ? BaseUrl.create : BaseUrl.update;

    try {
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.fields['nama_produk'] = _namaController.text;
      request.fields['stok'] = _kodeController.text;
      request.fields['harga'] = _hargaController.text;
      if (widget.produk != null) request.fields['id'] = widget.produk!.id;

      // PERBAIKAN: Cara upload file di Web
      if (_pickedFile != null) {
        request.files.add(http.MultipartFile.fromBytes(
          'gambar',
          _webImage!,
          filename: _pickedFile!.name,
        ));
      }

      var response = await request.send();
      if (response.statusCode == 200) {
        if (!mounted) return;
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (c) => const ProdukPage()), (r) => false);
      }
    } catch (e) {
      print("Error: $e");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Form Produk")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            GestureDetector(
              onTap: _pickImage,
              child: Container(
                height: 150, width: double.infinity,
                color: Colors.grey[300],
                // PERBAIKAN: Gunakan Image.memory untuk menampilkan gambar yang baru dipilih
                child: _webImage == null 
                  ? const Icon(Icons.camera_alt, size: 50) 
                  : Image.memory(_webImage!, fit: BoxFit.cover),
              ),
            ),
            TextField(controller: _namaController, decoration: const InputDecoration(labelText: "Nama")),
            TextField(controller: _kodeController, decoration: const InputDecoration(labelText: "Stok")),
            TextField(controller: _hargaController, decoration: const InputDecoration(labelText: "Harga")),
            const SizedBox(height: 20),
            _isLoading ? const CircularProgressIndicator() : ElevatedButton(onPressed: simpanData, child: const Text("SIMPAN"))
          ],
        ),
      ),
    );
  }
}