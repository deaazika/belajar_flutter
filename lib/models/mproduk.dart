class Mproduk {
  String id;
  String namaElektro;
  String kodeElektro;
  String harga;
  String? gambar; // Tambahkan ini

  Mproduk({
    required this.id,
    required this.namaElektro,
    required this.kodeElektro,
    required this.harga,
    this.gambar, // Tambahkan ini
  });

  factory Mproduk.fromJson(Map<String, dynamic> json) {
    return Mproduk(
      id: json['id'].toString(),
      namaElektro: json['nama_produk'],
      kodeElektro: json['stok'].toString(),
      harga: json['harga'].toString(),
      gambar: json['gambar'], // Tambahkan ini
    );
  }
}