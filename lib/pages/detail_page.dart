import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/kalkulator_controller.dart';
import '../model/kalkulasi.dart';
import '../theme/neubrutal_theme.dart';
import '../widgets/neo_widgets.dart';

/// Halaman Detail: menampilkan rincian satu perhitungan dari riwayat.
class DetailPage extends StatelessWidget {
  final Kalkulasi item;

  const DetailPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    // Dependency Injection: mengakses controller yang sama dengan halaman Home.
    final controller = Get.find<KalkulatorController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('DETAIL PERHITUNGAN'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
          children: [
            // Ringkasan perhitungan.
            NeoBox(
              color: NeoColors.yellow,
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(
                    item.ringkasan,
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -1,
                      color: NeoColors.black,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 14),
                  const Divider(color: NeoColors.black, thickness: 3),
                  const SizedBox(height: 14),
                  // Keterangan kalimat sesuai jenis operasi.
                  Text(
                    item.keterangan,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                      color: NeoColors.black,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Rincian field: angka pertama, jenis operasi, angka kedua, hasil.
            const NeoSectionTitle(text: 'RINCIAN'),
            const SizedBox(height: 14),
            NeoBox(
              color: NeoColors.white,
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  _BarisDetail(
                    label: 'Angka Pertama',
                    nilai: Kalkulasi.formatAngka(item.angkaPertama),
                  ),
                  const Divider(color: NeoColors.black, thickness: 3),
                  _BarisDetail(
                    label: 'Jenis Operasi',
                    nilai: '${item.namaOperasi} (${item.symbol})',
                  ),
                  const Divider(color: NeoColors.black, thickness: 3),
                  _BarisDetail(
                    label: 'Angka Kedua',
                    nilai: Kalkulasi.formatAngka(item.angkaKedua),
                  ),
                  const Divider(color: NeoColors.black, thickness: 3),
                  _BarisDetail(
                    label: 'Hasil Perhitungan',
                    nilai: Kalkulasi.formatAngka(item.hasil),
                    highlight: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            NeoButton(
              key: const Key('buttonKembali'),
              label: 'KEMBALI KE RIWAYAT',
              icon: Icons.arrow_back,
              color: NeoColors.blue,
              foregroundColor: NeoColors.white,
              // Navigation Management: Get.back() dijalankan oleh controller.
              onPressed: controller.kembaliKeRiwayat,
            ),
          ],
        ),
      ),
    );
  }
}

/// Baris label dan nilai pada kartu rincian.
class _BarisDetail extends StatelessWidget {
  final String label;
  final String nilai;
  final bool highlight;

  const _BarisDetail({
    required this.label,
    required this.nilai,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: NeoColors.black,
              fontSize: 14,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(width: 12),
          // Flexible: nilai yang panjang turun baris, tidak melewati layar.
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: highlight ? NeoColors.green : NeoColors.cream,
                border: Border.all(
                  color: NeoColors.black,
                  width: NeoTheme.borderWidth,
                ),
              ),
              child: Text(
                nilai,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  color: NeoColors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
