import 'package:flutter/material.dart';
import '../models/produk.dart';
import '../services/produk_service.dart';
import 'produk_form_screen.dart';

class ProdukScreen extends StatefulWidget {
  const ProdukScreen({super.key});

  @override
  State<ProdukScreen> createState() => _ProdukScreenState();
}

class _ProdukScreenState extends State<ProdukScreen> {
  final ProdukService _produkService = ProdukService();
  List<Produk> _produkList = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _fetchProduk();
  }

  Future<void> _fetchProduk() async {
    setState(() => _loading = true);
    final data = await _produkService.getAllProduk();
    setState(() {
      _produkList = data;
      _loading = false;
    });
  }

  void _hapusProduk(int id) async {
    await _produkService.hapusProduk(id);
    _fetchProduk();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Data Produk")),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ProdukFormScreen()),
          );
          _fetchProduk();
        },
        child: const Icon(Icons.add),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _produkList.isEmpty
              ? const Center(child: Text("Belum ada produk"))
              : ListView.builder(
                  itemCount: _produkList.length,
                  itemBuilder: (context, index) {
                    final p = _produkList[index];
                    return Card(
                      margin: const EdgeInsets.all(8),
                      child: ListTile(
                        title: Text(p.namaProduk),
                        subtitle: Text("Rp ${p.hargaProduk} | ${p.kategori}"),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit),
                              onPressed: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => ProdukFormScreen(produk: p),
                                  ),
                                );
                                _fetchProduk();
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () => _hapusProduk(p.id!),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
