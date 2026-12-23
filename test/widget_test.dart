import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:prak_m9/controller/kalkulator_controller.dart';
import 'package:prak_m9/main.dart';
import 'package:prak_m9/model/kalkulasi.dart';

void main() {
  // Catatan: GetMaterialApp memakai GlobalKey global milik GetX, sehingga
  // seluruh pengujian dilakukan pada satu instance aplikasi agar tidak
  // terjadi bentrok key.
  testWidgets('Kalkulator: hitung, validasi, dan management riwayat', (
    tester,
  ) async {
    await tester.pumpWidget(const PrakM9App());
    await tester.pumpAndSettle();

    final controller = Get.find<KalkulatorController>();

    // ---------- Halaman Home menampilkan form ----------
    expect(find.text('HITUNG PERHITUNGAN'), findsOneWidget);
    expect(find.text('RIWAYAT PERHITUNGAN'), findsOneWidget);

    // ---------- Validasi: input kosong memunculkan alert pop-up ----------
    await tester.tap(find.byKey(const Key('buttonHitung')));
    await tester.pumpAndSettle();

    // Alert pop-up tampil dan riwayat tetap kosong.
    expect(find.text('INPUT TIDAK VALID'), findsOneWidget);
    expect(controller.riwayat, isEmpty);

    // Menutup alert.
    await tester.tap(find.byKey(const Key('buttonTutupAlert')));
    await tester.pumpAndSettle();
    expect(find.text('INPUT TIDAK VALID'), findsNothing);

    // ---------- Perhitungan penjumlahan ----------
    await tester.enterText(find.byKey(const Key('fieldAngkaPertama')), '3');
    await tester.enterText(find.byKey(const Key('fieldAngkaKedua')), '3');
    await tester.tap(find.byKey(const Key('buttonHitung')));
    await tester.pumpAndSettle();

    expect(controller.riwayat.length, 1);
    expect(find.text('3 + 3 = 6'), findsOneWidget);

    // ---------- Form otomatis dikosongkan setelah hitung berhasil ----------
    expect(controller.textAngkaPertama.text, isEmpty);
    expect(controller.textAngkaKedua.text, isEmpty);

    // ---------- Perhitungan pengurangan ----------
    await tester.enterText(find.byKey(const Key('fieldAngkaPertama')), '3');
    await tester.enterText(find.byKey(const Key('fieldAngkaKedua')), '1');
    controller.setOperasi(Operasi.kurang);
    await tester.pump();
    await tester.tap(find.byKey(const Key('buttonHitung')));
    await tester.pumpAndSettle();

    expect(controller.riwayat.length, 2);
    expect(find.text('3 - 1 = 2'), findsOneWidget);

    // ---------- Perhitungan pembagian (desimal) ----------
    await tester.enterText(find.byKey(const Key('fieldAngkaPertama')), '7');
    await tester.enterText(find.byKey(const Key('fieldAngkaKedua')), '2');
    controller.setOperasi(Operasi.bagi);
    await tester.pump();
    await tester.tap(find.byKey(const Key('buttonHitung')));
    await tester.pumpAndSettle();

    expect(controller.riwayat.length, 3);
    expect(find.text('7 ÷ 2 = 3.5'), findsOneWidget);

    // ---------- Validasi: pembagian dengan nol ditolak ----------
    await tester.enterText(find.byKey(const Key('fieldAngkaPertama')), '7');
    await tester.enterText(find.byKey(const Key('fieldAngkaKedua')), '0');
    await tester.tap(find.byKey(const Key('buttonHitung')));
    await tester.pumpAndSettle();

    // Riwayat tidak bertambah dan alert error tampil.
    expect(controller.riwayat.length, 3);
    expect(find.text('INPUT TIDAK VALID'), findsOneWidget);

    await tester.tap(find.byKey(const Key('buttonTutupAlert')));
    await tester.pumpAndSettle();

    // ---------- Hapus satu item riwayat (dengan konfirmasi) ----------
    await tester.ensureVisible(find.byKey(const Key('hapusItem0')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('hapusItem0')));
    await tester.pumpAndSettle();

    // Dialog konfirmasi muncul dan riwayat belum terhapus.
    expect(find.text('HAPUS RIWAYAT?'), findsOneWidget);
    expect(controller.riwayat.length, 3);

    // Membatalkan tidak menghapus data.
    await tester.tap(find.byKey(const Key('buttonBatalHapusItem')));
    await tester.pumpAndSettle();
    expect(controller.riwayat.length, 3);

    // Mengonfirmasi menghapus satu item.
    await tester.tap(find.byKey(const Key('hapusItem0')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('buttonKonfirmasiHapusItem')));
    await tester.pumpAndSettle();
    expect(controller.riwayat.length, 2);

    // ---------- Hapus seluruh riwayat ----------
    // Tombol hapus semua berada di AppBar agar tidak tertutup snackbar.
    await tester.tap(find.byKey(const Key('buttonHapusSemua')));
    await tester.pumpAndSettle();

    // Dialog konfirmasi tampil.
    expect(find.text('HAPUS SEMUA RIWAYAT?'), findsOneWidget);

    await tester.tap(find.text('HAPUS'));
    await tester.pumpAndSettle();
    expect(controller.riwayat, isEmpty);

    // Tutup seluruh antrean snackbar Get.snackbar() dan biarkan timer
    // snackbar yang tersisa selesai agar tidak ada timer menggantung.
    Get.closeAllSnackbars();
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(seconds: 5));
    }
    await tester.pumpAndSettle();
  });

  test('Model Kalkulasi menghasilkan ringkasan dan keterangan', () {
    const kalkulasi = Kalkulasi(
      angkaPertama: 3,
      angkaKedua: 3,
      operasi: Operasi.tambah,
      hasil: 6,
    );

    expect(kalkulasi.ringkasan, '3 + 3 = 6');
    expect(kalkulasi.keterangan, 'Hasil penjumlahan antara 3 dan 3 adalah 6');
    expect(Kalkulasi.formatAngka(3.0), '3');
    expect(Kalkulasi.formatAngka(3.5), '3.5');
  });
}
