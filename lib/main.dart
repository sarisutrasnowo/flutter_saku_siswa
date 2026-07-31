import 'package:flutter/material.dart';

void main() {
  runApp(const SakuSiswaApp());
}

class SakuSiswaApp extends StatelessWidget {
  const SakuSiswaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SakuSiswa',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFFFDF4), // Kuning gading terang khas retro-blocky
        primaryColor: const Color(0xFFFF5757),
        fontFamily: 'Courier', // Memberikan kesan retro/blocky
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int saldo = 0;
  final List<String> riwayat = [];

  // Fungsi Tambah Saldo dengan Dialog Blocky
  void _tambahSaldo() {
    setState(() {
      saldo += 50000;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text(
          "hore! uang saku bertambah Rp 50.000 🎉",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        backgroundColor: const Color(0xFFFFDE59),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: const BorderSide(color: Colors.black, width: 3),
        ),
      ),
    );
  }

  // Fungsi Catat Pengeluaran
  void _catatPengeluaran() {
    setState(() {
      if (saldo >= 15000) {
        saldo -= 15000;
        riwayat.insert(0, "Jajan Kantin - Rp 15.000");
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text(
              "Duh, saldo kurang buat jajan! 😭",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
            ),
            backgroundColor: const Color(0xFFFF5757),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
              side: const BorderSide(color: Colors.black, width: 3),
            ),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: AppBar(
          backgroundColor: const Color(0xFFFFDE59),
          elevation: 0,
          shape: const Border(
            bottom: BorderSide(color: Colors.black, width: 4),
          ),
          title: const Text(
            "⚡ SAKUSISWA.SYS ⚡",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w900,
              fontSize: 22,
              letterSpacing: 1.5,
            ),
          ),
          centerTitle: true,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- KOTAK SALDO BLOCKY ---
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF7ED957), // Hijau neon terang
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.black, width: 4),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black,
                    offset: Offset(6, 6),
                    blurRadius: 0, // Hard shadow khas neo-brutalism
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "SISA UANG SAKU SAAT INI",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w800,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Rp $saldo",
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w900,
                      fontSize: 36,
                    ),
                  ),
                  const SizedBox(height: 15),
                  // Tombol Tambah Saldo di dalam Card
                  BlockyButton(
                    text: "ISIKAN UANG SAKU (+Rp50.000)",
                    color: const Color(0xFFFFDE59),
                    onTap: _tambahSaldo,
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            
            // --- BAGIAN RIWAYAT ---
            const Text(
              "📜 RIWAYAT PENGELUARAN",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w900,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 10),

            Expanded(
              child: riwayat.isEmpty
                  ? Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.black, width: 3),
                        boxShadow: const [
                          BoxShadow(color: Colors.black, offset: Offset(4, 4))
                        ],
                      ),
                      child: const Center(
                        child: Text(
                          "Belum ada pengeluaran hari ini. Hemat banget! 🥳",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: riwayat.length,
                      itemBuilder: (context, index) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF914D),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.black, width: 3),
                            boxShadow: const [
                              BoxShadow(color: Colors.black, offset: Offset(3, 3))
                            ],
                          ),
                          child: Text(
                            riwayat[index],
                            style: const TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 14,
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      
      // --- TOMBOL UTAMA BAWAH (FLOATING / ACTION) ---
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SizedBox(
          width: double.infinity,
          height: 55,
          child: BlockyButton(
            text: "[-] CATAT PENGELUARAN (-Rp15.000)",
            color: const Color(0xFFFF5757), // Merah terang
            textColor: Colors.white,
            onTap: _catatPengeluaran,
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

// Widget Custom Tombol Efek Unik Blocky (Bisa Membal saat Ditekan)
class BlockyButton extends StatefulWidget {
  final String text;
  final Color color;
  final Color textColor;
  final VoidCallback onTap;

  const BlockyButton({
    super.key,
    required this.text,
    required this.color,
    this.textColor = Colors.black,
    required this.onTap,
  });

  @override
  State<BlockyButton> createState() => _BlockyButtonState();
}

class _BlockyButtonState extends State<BlockyButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 50),
        transform: Matrix4.identity()
          ..translate(_isPressed ? 4.0 : 0.0, _isPressed ? 4.0 : 0.0),
        decoration: BoxDecoration(
          color: widget.color,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.black, width: 3),
          boxShadow: _isPressed
              ? [] // Hilangkan bayangan saat ditekan supaya efeknya masuk ke dalam
              : const [
                  BoxShadow(
                    color: Colors.black,
                    offset: Offset(4, 4),
                    blurRadius: 0,
                  ),
                ],
        ),
        alignment: Alignment.center,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Text(
            widget.text,
            style: TextStyle(
              color: widget.textColor,
              fontWeight: FontWeight.w900,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }
}