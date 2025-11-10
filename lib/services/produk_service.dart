import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/produk.dart';

class ProdukService {
  final supabase = Supabase.instance.client;

  Future<List<Produk>> getAllProduk() async {
    final data = await supabase.from('produk').select().order('id', ascending: true);
    return (data as List).map((e) => Produk.fromJson(e)).toList();
  }

  Future<void> tambahProduk(Produk produk) async {
    await supabase.from('produk').insert(produk.toJson());
  }

  Future<void> updateProduk(int id, Produk produk) async {
    await supabase.from('produk').update(produk.toJson()).eq('id', id);
  }

  Future<void> hapusProduk(int id) async {
    await supabase.from('produk').delete().eq('id', id);
  }
}
