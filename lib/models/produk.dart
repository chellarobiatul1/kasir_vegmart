class Produk {
  final int? id;
  final String namaProduk;
  final int hargaProduk;
  final String kategori;
  final String? gambar;

  Produk({
    this.id,
    required this.namaProduk,
    required this.hargaProduk,
    required this.kategori,
    this.gambar,
  });

  factory Produk.fromJson(Map<String, dynamic> json) {
    return Produk(
      id: json['id'],
      namaProduk: json['nama_produk'],
      hargaProduk: json['harga_produk'],
      kategori: json['kategori'],
      gambar: json['gambar'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nama_produk': namaProduk,
      'harga_produk': hargaProduk,
      'kategori': kategori,
      'gambar': gambar,
    };
  }
}
