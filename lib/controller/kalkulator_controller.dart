import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../model/kalkulasi.dart';
import '../theme/neubrutal_theme.dart';

class KalkulatorController extends GetxController {
  final TextEditingController textAngkaPertama = TextEditingController();
  final TextEditingController textAngkaKedua = TextEditingController();
  final RxString angkaPertama = ''.obs;
  final RxString angkaKedua = ''.obs;
  final Rx<Operasi> operasiTerpilih = Operasi.tambah.obs;
  final RxString pesanValidasi = ''.obs;
  final RxList<Kalkulasi> riwayat = <Kalkulasi>[].obs;
  void setAngkaPertama(String value) {
    angkaPertama.value = value;
    pesanValidasi.value = '';
  }

  void setAngkaKedua(String value) {
    angkaKedua.value = value;
    pesanValidasi.value = '';
  }

  void setOperasi(Operasi value) {
    operasiTerpilih.value = value;
    pesanValidasi.value = '';
  }

  static bool isAngkaValid(String value) {
    return RegExp(r'^-?\d*\.?\d+$').hasMatch(value.trim());
  }

  void resetForm() {
    textAngkaPertama.clear();
    textAngkaKedua.clear();
    angkaPertama.value = '';
    angkaKedua.value = '';
    pesanValidasi.value = '';
  }

  @override
  void onClose() {
    textAngkaPertama.dispose();
    textAngkaKedua.dispose();
    super.onClose();
  }

  bool hitung() {
    final textPertama = angkaPertama.value.trim();
    final textKedua = angkaKedua.value.trim();

    if (textPertama.isEmpty) {
      _tampilkanError('Angka pertama tidak boleh kosong.');
      return false;
    }
    if (!isAngkaValid(textPertama)) {
      _tampilkanError('Angka pertama harus berupa angka yang valid.');
      return false;
    }

    if (textKedua.isEmpty) {
      _tampilkanError('Angka kedua tidak boleh kosong.');
      return false;
    }
    if (!isAngkaValid(textKedua)) {
      _tampilkanError('Angka kedua harus berupa angka yang valid.');
      return false;
    }

    final pertama = double.parse(textPertama);
    final kedua = double.parse(textKedua);

    if (operasiTerpilih.value == Operasi.bagi && kedua == 0) {
      _tampilkanError('Tidak dapat membagi dengan angka nol.');
      return false;
    }

    double hasil;
    switch (operasiTerpilih.value) {
      case Operasi.tambah:
        hasil = pertama + kedua;
      case Operasi.kurang:
        hasil = pertama - kedua;
      case Operasi.kali:
        hasil = pertama * kedua;
      case Operasi.bagi:
        hasil = pertama / kedua;
    }

    riwayat.add(
      Kalkulasi(
        angkaPertama: pertama,
        angkaKedua: kedua,
        operasi: operasiTerpilih.value,
        hasil: hasil,
      ),
    );

    Get.snackbar(
      'BERHASIL',
      'Perhitungan tersimpan: '
          '${Kalkulasi.formatAngka(pertama)} ${_symbol(operasiTerpilih.value)} '
          '${Kalkulasi.formatAngka(kedua)} = ${Kalkulasi.formatAngka(hasil)}',
      duration: durasiSnackbar,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: NeoColors.green,
      colorText: NeoColors.black,
      borderColor: NeoColors.black,
      borderWidth: 2,
      borderRadius: 0,
      margin: const EdgeInsets.all(12),
      titleText: _judulSnackbar('BERHASIL', NeoColors.black),
      messageText: _pesanSnackbar(
        'Perhitungan tersimpan: '
        '${Kalkulasi.formatAngka(pertama)} ${_symbol(operasiTerpilih.value)} '
        '${Kalkulasi.formatAngka(kedua)} = ${Kalkulasi.formatAngka(hasil)}',
        NeoColors.black,
      ),
    );

    return true;
  }

  void hapusItem(int index) {
    if (index < 0 || index >= riwayat.length) {
      return;
    }
    final item = riwayat.removeAt(index);
    Get.snackbar(
      'RIWAYAT DIHAPUS',
      '${item.ringkasan} telah dihapus dari riwayat.',
      duration: durasiSnackbar,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: NeoColors.pink,
      colorText: NeoColors.black,
      borderColor: NeoColors.black,
      borderWidth: 2,
      borderRadius: 0,
      margin: const EdgeInsets.all(12),
      titleText: _judulSnackbar('RIWAYAT DIHAPUS', NeoColors.black),
      messageText: _pesanSnackbar(
        '${item.ringkasan} telah dihapus dari riwayat.',
        NeoColors.black,
      ),
    );
  }

  void hapusSemua() {
    if (riwayat.isEmpty) {
      Get.snackbar(
        'RIWAYAT KOSONG',
        'Tidak ada riwayat perhitungan untuk dihapus.',
        duration: durasiSnackbar,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: NeoColors.yellow,
        colorText: NeoColors.black,
        borderColor: NeoColors.black,
        borderWidth: 2,
        borderRadius: 0,
        margin: const EdgeInsets.all(12),
        titleText: _judulSnackbar('RIWAYAT KOSONG', NeoColors.black),
        messageText: _pesanSnackbar(
          'Tidak ada riwayat perhitungan untuk dihapus.',
          NeoColors.black,
        ),
      );
      return;
    }
    riwayat.clear();
    Get.snackbar(
      'RIWAYAT DIHAPUS',
      'Seluruh riwayat perhitungan telah dihapus.',
      duration: durasiSnackbar,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: NeoColors.pink,
      colorText: NeoColors.black,
      borderColor: NeoColors.black,
      borderWidth: 2,
      borderRadius: 0,
      margin: const EdgeInsets.all(12),
      titleText: _judulSnackbar('RIWAYAT DIHAPUS', NeoColors.black),
      messageText: _pesanSnackbar(
        'Seluruh riwayat perhitungan telah dihapus.',
        NeoColors.black,
      ),
    );
  }

  void kembaliKeRiwayat() {
    Get.back(closeOverlays: true);
  }

  static const Duration durasiSnackbar = Duration(seconds: 3);

  Widget _judulSnackbar(String teks, Color warna) {
    return Text(
      teks,
      style: TextStyle(
        color: warna,
        fontWeight: FontWeight.w900,
        fontSize: 16,
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _pesanSnackbar(String teks, Color warna) {
    return Text(
      teks,
      style: TextStyle(color: warna, fontWeight: FontWeight.w900, fontSize: 14),
    );
  }

  void _tampilkanError(String pesan) {
    pesanValidasi.value = pesan;
    Get.snackbar(
      'VALIDASI GAGAL',
      pesan,
      duration: durasiSnackbar,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: NeoColors.red,
      colorText: NeoColors.white,
      borderColor: NeoColors.black,
      borderWidth: 2,
      borderRadius: 0,
      margin: const EdgeInsets.all(12),
      titleText: _judulSnackbar('VALIDASI GAGAL', NeoColors.white),
      messageText: _pesanSnackbar(pesan, NeoColors.white),
    );
  }

  String _symbol(Operasi operasi) {
    switch (operasi) {
      case Operasi.tambah:
        return '+';
      case Operasi.kurang:
        return '-';
      case Operasi.kali:
        return '×';
      case Operasi.bagi:
        return '÷';
    }
  }
}
