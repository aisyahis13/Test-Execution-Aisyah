import 'package:flutter_test/flutter_test.dart';
import 'package:kasirmadura/data/models/laporan_item.dart';
import 'package:kasirmadura/data/models/laporan_transaksi.dart';
import 'package:kasirmadura/data/models/laporan_harian.dart';

void main() {
  group('Laporan Model Unit Test', () {

    // =========================
    // Test LaporanItem
    // =========================
    test('LaporanItem.fromJson memetakan data dengan benar', () {
      // Arrange
      final Map<String, dynamic> json = {
        'namaProduk': 'Indomie',
        'jumlah': 2,
        'hargaSatuan': 3500,
        'total': 7000,
      };

      // Act
      final item = LaporanItem.fromJson(json);

      // Assert
      expect(item.namaProduk, 'Indomie');
      expect(item.jumlah, 2);
      expect(item.hargaSatuan, 3500);
      expect(item.total, 7000);
    });

    // =========================
    // Test LaporanResponseModel
    // =========================
    test('LaporanResponseModel.fromJson memetakan laporan transaksi', () {
      // Arrange
      final Map<String, dynamic> json = {
        'tanggal': '2025-12-14',
        'namaToko': 'Warung Madura',
        'namaKasir': 'Aisyah',
        'totalPenjualan': 7000,
        'produkTerjual': [
          {
            'namaProduk': 'Indomie',
            'jumlah': 2,
            'hargaSatuan': 3500,
            'total': 7000,
          }
        ],
      };

      // Act
      final laporan = LaporanResponseModel.fromJson(json);

      // Assert
      expect(laporan.tanggal, '2025-12-14');
      expect(laporan.namaToko, 'Warung Madura');
      expect(laporan.namaKasir, 'Aisyah');
      expect(laporan.totalPenjualan, 7000);
      expect(laporan.produkTerjual.length, 1);
      expect(laporan.produkTerjual.first.namaProduk, 'Indomie');
    });

    // =========================
    // Test DailyReport
    // =========================
    test('DailyReport.fromJson memetakan laporan harian dengan benar', () {
      // Arrange
      final Map<String, dynamic> json = {
        'tanggal': '2025-12-14',
        'totalHarian': 7000,
        'transaksi': [
          {
            'tanggal': '2025-12-14',
            'namaToko': 'Warung Madura',
            'namaKasir': 'Aisyah',
            'totalPenjualan': 7000,
            'produkTerjual': [
              {
                'namaProduk': 'Indomie',
                'jumlah': 2,
                'hargaSatuan': 3500,
                'total': 7000,
              }
            ],
          }
        ],
      };

      // Act
      final report = DailyReport.fromJson(json);

      // Assert
      expect(report.tanggal, '2025-12-14');
      expect(report.totalHarian, 7000);
      expect(report.transaksi.length, 1);
      expect(report.transaksi.first.namaKasir, 'Aisyah');
    });

  });
}
