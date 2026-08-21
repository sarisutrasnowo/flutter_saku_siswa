import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _totalSaldo = 0;
  List<Map<String, dynamic>> _riwayatPengeluaran = [];

  @override
  void initState() {
    super.initState();
    _muatDataLokal();
  }

  // ===================== LOGIKA SHAREDPREFERENCES =====================

  Future<void> _muatDataLokal() async {
    final prefs = await SharedPreferences.getInstance();

    final totalSaldo = prefs.getInt('total_saldo') ?? 0;
    final dataStringList = prefs.getStringList('riwayat');

    final riwayat = dataStringList
            ?.map((item) => jsonDecode(item) as Map<String, dynamic>)
            .toList() ??
        [];

    if (!mounted) return;

    setState(() {
      _totalSaldo = totalSaldo;
      _riwayatPengeluaran = riwayat;
    });
  }

  Future<void> _simpanDataLokal() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setInt('total_saldo', _totalSaldo);

    final dataStringList =
        _riwayatPengeluaran.map((item) => jsonEncode(item)).toList();

    await prefs.setStringList('riwayat', dataStringList);
  }

  void _tambahPengeluaran(String judul, int nominal) {
    if (judul.trim().isEmpty || nominal <= 0) {
      return;
    }

    setState(() {
      _totalSaldo -= nominal;

      _riwayatPengeluaran.insert(0, {
        'judul': judul.trim(),
        'nominal': nominal,
        'tanggal': DateTime.now().toString().substring(0, 10),
      });
    });

    _simpanDataLokal();
  }

  // ===================== MODAL BOTTOM SHEET =====================

  void _tampilkanModalInput() {
    final judulController = TextEditingController();
    final nominalController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          top: 20,
          left: 20,
          right: 20,
          bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Tambah Pengeluaran',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            TextField(
              controller: judulController,
              decoration: const InputDecoration(
                labelText: 'Keterangan Pengeluaran',
                hintText: 'Contoh: Beli Pop Ice',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: nominalController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Nominal (Rp)',
                hintText: 'Contoh: 5000',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  final judul = judulController.text;
                  final nominal =
                      int.tryParse(nominalController.text) ?? 0;

                  _tambahPengeluaran(judul, nominal);

                  judulController.dispose();
                  nominalController.dispose();

                  Navigator.pop(ctx);
                },
                child: const Text('Simpan'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===================== UI =====================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SakuSiswa Dashboard'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              color: Colors.teal.shade700,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text(
                      'Sisa Uang Saku Saat Ini',
                      style: TextStyle(
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Rp $_totalSaldo',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextButton.icon(
                      onPressed: () {
                        setState(() {
                          _totalSaldo += 50000;
                        });

                        _simpanDataLokal();
                      },
                      icon: const Icon(
                        Icons.add_card,
                        color: Colors.white,
                      ),
                      label: const Text(
                        'Isi Uang Saku (+Rp50.000)',
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Riwayat Pengeluaran',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: _riwayatPengeluaran.isEmpty
                  ? const Center(
                      child: Text(
                        'Belum ada pengeluaran hari ini. Hemat banget! 🎉',
                      ),
                    )
                  : ListView.builder(
                      itemCount: _riwayatPengeluaran.length,
                      itemBuilder: (context, index) {
                        final item = _riwayatPengeluaran[index];

                        return Card(
                          child: ListTile(
                            leading: const CircleAvatar(
                              child: Icon(
                                Icons.shopping_bag_outlined,
                              ),
                            ),
                            title: Text(
                              item['judul'].toString(),
                            ),
                            subtitle: Text(
                              item['tanggal'].toString(),
                            ),
                            trailing: Text(
                              '- Rp ${item['nominal']}',
                              style: const TextStyle(
                                color: Colors.red,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _tampilkanModalInput,
        icon: const Icon(Icons.remove_circle_outline),
        label: const Text('Catat Pengeluaran'),
      ),
    );
  }
}