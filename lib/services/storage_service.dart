import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String KEY_SALDO = 'total_saldo';
  static const String KEY_RIWAYAT = 'riwayat';

  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  late SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<void> simpanDataLokal({
    required int totalSaldo,
    required List<Map<String, dynamic>> riwayat,
  }) async {
    try {
      await _prefs.setInt(KEY_SALDO, totalSaldo);
      List<String> dataStringList = riwayat.map((item) {
        return jsonEncode(item);
      }).toList();
      await _prefs.setStringList(KEY_RIWAYAT, dataStringList);
      print('✅ Data berhasil disimpan');
    } catch (e) {
      print('❌ Gagal menyimpan data: $e');
      rethrow;
    }
  }

  Future<Map<String, dynamic>> muatDataLokal() async {
    try {
      int saldo = _prefs.getInt(KEY_SALDO) ?? 0;
      List<String>? dataStringList = _prefs.getStringList(KEY_RIWAYAT);
      List<Map<String, dynamic>> riwayat = [];
      if (dataStringList != null && dataStringList.isNotEmpty) {
        riwayat = dataStringList.map((item) {
          return jsonDecode(item) as Map<String, dynamic>;
        }).toList();
      }
      return {
        'saldo': saldo,
        'riwayat': riwayat,
      };
    } catch (e) {
      print('❌ Gagal memuat data: $e');
      return {
        'saldo': 0,
        'riwayat': [],
      };
    }
  }

  Future<void> tambahTransaksi({
    required int saldoSaatIni,
    required List<Map<String, dynamic>> riwayatSaatIni,
    required String judul,
    required int nominal,
  }) async {
    Map<String, dynamic> transaksiBaru = {
      'judul': judul,
      'nominal': nominal,
      'waktu': DateTime.now().toIso8601String(),
    };
    List<Map<String, dynamic>> riwayatBaru = List.from(riwayatSaatIni);
    riwayatBaru.add(transaksiBaru);
    int saldoBaru = saldoSaatIni - nominal;
    await simpanDataLokal(
      totalSaldo: saldoBaru,
      riwayat: riwayatBaru,
    );
  }
}