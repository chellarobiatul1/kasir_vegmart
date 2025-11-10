import 'package:flutter/material.dart';
import '../models/produk.dart';
import '../services/produk_service.dart';

class ProdukFormScreen extends StatefulWidget {
  final Produk? produk;
  const ProdukFormScreen({super.key, this.produk});

  @override
  State<ProdukFormScreen> createState() => _ProdukFormScreenState();
}

class _ProdukFormScreenState extends State<ProdukFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _hargaController = TextEditingController();
  final _kategoriController = TextEditingController();
  final _produkService = ProdukService();

  @override
  void initState() {
    super.initState();
    if (widget.produk != null) {
      _namaController.text = widget.produk!.namaProduk;
      _hargaController.text = widget.produk!.hargaProduk.toString();
      _kategoriController.text = widget.produk!.kategori;
    }
  }

  void _simpanProduk() async {
    if (_formKey.currentState!.validate()) {
      final produk = Produk(
        namaProduk: _namaController.text,
        hargaProduk: int.parse(_hargaController.text),
        kategori: _kategoriController.text,
      );

      if (widget.produk == null) {
        await _produkService.tambahProduk(produk);
      } else {
        await _produkService.updateProduk(widget.produk!.id!, produk);
      }

      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text(widget.produk == null ? "Tambah Produk" : "Edit Produk")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _namaController,
                decoration: const InputDecoration(labelText: "Nama Produk"),
                validator: (v) =>
                    v == null || v.isEmpty ? "Nama tidak boleh kosong" : null,
              ),
              TextFormField(
                controller: _hargaController,
                decoration: const InputDecoration(labelText: "Harga Produk"),
                keyboardType: TextInputType.number,
                validator: (v) =>
                    v == null || v.isEmpty ? "Harga tidak boleh kosong" : null,
              ),
              TextFormField(
                controller: _kategoriController,
                decoration: const InputDecoration(labelText: "Kategori"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _simpanProduk,
                child: const Text("Simpan"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
