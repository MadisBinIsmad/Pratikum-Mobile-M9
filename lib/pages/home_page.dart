import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/kalkulator_controller.dart';
import '../model/kalkulasi.dart';
import '../theme/neubrutal_theme.dart';
import '../widgets/neo_widgets.dart';
import 'detail_page.dart';

/// Halaman Home: berisi form perhitungan dan daftar riwayat.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // ---------- Dependency Injection ----------
  // Mendaftarkan controller sebagai dependency GetX.
  @override
  void initState() {
    super.initState();
    Get.put(KalkulatorController());
  }

  // TextFormField dengan validasi built-in.
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    // Dependency Injection: mengakses controller yang sudah didaftarkan.
    final controller = Get.find<KalkulatorController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('KALKULATOR'),
        actions: [
          // Tombol hapus seluruh riwayat diletakkan di AppBar agar tidak
          // tertutup oleh snackbar yang muncul di bagian bawah layar.
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Tooltip(
              message: 'Hapus Semua Riwayat',
              child: Semantics(
                button: true,
                label: 'Hapus Semua Riwayat',
                child: GestureDetector(
                  key: const Key('buttonHapusSemua'),
                  onTap: () => _konfirmasiHapusSemua(controller),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: NeoColors.red,
                      border: Border.all(
                        color: NeoColors.black,
                        width: NeoTheme.borderWidth,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: NeoColors.black,
                          offset: NeoTheme.shadowOffset,
                          blurRadius: 0,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.delete_sweep,
                      color: NeoColors.white,
                      size: 22,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
          children: [
            // ---------- Form input ----------
            NeoBox(
              color: NeoColors.white,
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const NeoSectionTitle(
                      text: 'HITUNG PERHITUNGAN',
                      color: NeoColors.blue,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      key: const Key('fieldAngkaPertama'),
                      controller: controller.textAngkaPertama,
                      onChanged: controller.setAngkaPertama,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                        signed: true,
                      ),
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        color: NeoColors.black,
                        fontSize: 18,
                      ),
                      decoration: const InputDecoration(
                        labelText: 'Angka Pertama',
                        prefixIcon: Icon(Icons.numbers),
                      ),
                      validator: (value) {
                        final teks = value?.trim() ?? '';
                        if (teks.isEmpty) {
                          return 'Angka pertama tidak boleh kosong';
                        }
                        if (!KalkulatorController.isAngkaValid(teks)) {
                          return 'Masukkan angka yang valid';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      key: const Key('fieldAngkaKedua'),
                      controller: controller.textAngkaKedua,
                      onChanged: controller.setAngkaKedua,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                        signed: true,
                      ),
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        color: NeoColors.black,
                        fontSize: 18,
                      ),
                      decoration: const InputDecoration(
                        labelText: 'Angka Kedua',
                        prefixIcon: Icon(Icons.numbers),
                      ),
                      validator: (value) {
                        final teks = value?.trim() ?? '';
                        if (teks.isEmpty) {
                          return 'Angka kedua tidak boleh kosong';
                        }
                        if (!KalkulatorController.isAngkaValid(teks)) {
                          return 'Masukkan angka yang valid';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    Obx(
                      () => DropdownButtonFormField<Operasi>(
                        key: const Key('dropdownOperasi'),
                        initialValue: controller.operasiTerpilih.value,
                        dropdownColor: NeoColors.white,
                        isExpanded: true,
                        icon: const Icon(Icons.arrow_drop_down),
                        style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          color: NeoColors.black,
                          fontSize: 16,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Jenis Operasi',
                          prefixIcon: Icon(Icons.calculate),
                        ),
                        items: Operasi.values.map((operasi) {
                          return DropdownMenuItem<Operasi>(
                            value: operasi,
                            child: Text(
                              _labelOperasi(operasi),
                              style: const TextStyle(
                                fontWeight: FontWeight.w900,
                                color: NeoColors.black,
                              ),
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            controller.setOperasi(value);
                          }
                        },
                      ),
                    ),
                    const SizedBox(height: 14),
                    // Pesan error validasi (mis. pembagian dengan nol).
                    Obx(
                      () => controller.pesanValidasi.value.isEmpty
                          ? const SizedBox.shrink()
                          : Container(
                              width: double.infinity,
                              margin: const EdgeInsets.only(bottom: 14),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: NeoColors.red,
                                border: Border.all(
                                  color: NeoColors.black,
                                  width: NeoTheme.borderWidth,
                                ),
                                boxShadow: const [
                                  BoxShadow(
                                    color: NeoColors.black,
                                    offset: NeoTheme.shadowOffset,
                                    blurRadius: 0,
                                  ),
                                ],
                              ),
                              child: Text(
                                controller.pesanValidasi.value,
                                style: const TextStyle(
                                  color: NeoColors.white,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                    ),
                    NeoButton(
                      key: const Key('buttonHitung'),
                      label: 'HITUNG',
                      icon: Icons.play_arrow,
                      color: NeoColors.yellow,
                      onPressed: () => _prosesHitung(controller),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 28),

            // ---------- Daftar riwayat ----------
            NeoSectionTitle(
              text: 'RIWAYAT PERHITUNGAN',
              color: NeoColors.black,
              // Reactive State Management: Obx() reacting to RxList.
              trailing: Obx(
                () => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: NeoColors.blue,
                    border: Border.all(
                      color: NeoColors.black,
                      width: NeoTheme.borderWidth,
                    ),
                  ),
                  child: Text(
                    '${controller.riwayat.length} ITEM',
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 12,
                      color: NeoColors.white,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Obx(
              () => controller.riwayat.isEmpty
                  ? NeoBox(
                      color: NeoColors.pink,
                      padding: const EdgeInsets.all(24),
                      child: const Center(
                        child: Text(
                          'Belum ada riwayat perhitungan.',
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            color: NeoColors.black,
                          ),
                        ),
                      ),
                    )
                  : Column(
                      children: controller.riwayat.asMap().entries.map((entry) {
                        final index = entry.key;
                        final item = entry.value;
                        return NeoBox(
                          key: Key('riwayatItem$index'),
                          color: NeoColors.white,
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: EdgeInsets.zero,
                          onTap: () {
                            // Navigation Management: Get.to().
                            Get.to(() => DetailPage(item: item));
                          },
                          child: ListTile(
                            leading: Container(
                              width: 42,
                              height: 42,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: _warnaOperasi(item.operasi),
                                border: Border.all(
                                  color: NeoColors.black,
                                  width: NeoTheme.borderWidth,
                                ),
                              ),
                              child: Text(
                                item.symbol,
                                style: const TextStyle(
                                  color: NeoColors.black,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 20,
                                ),
                              ),
                            ),
                            title: Text(
                              item.ringkasan,
                              style: const TextStyle(
                                color: NeoColors.black,
                                fontWeight: FontWeight.w900,
                                fontSize: 16,
                              ),
                            ),
                            subtitle: Text(
                              item.keterangan,
                              style: const TextStyle(
                                color: NeoColors.black87,
                                fontWeight: FontWeight.w700,
                                fontSize: 12,
                              ),
                            ),
                            trailing: Semantics(
                              button: true,
                              label: 'Hapus riwayat',
                              child: GestureDetector(
                                key: Key('hapusItem$index'),
                                onTap: () =>
                                    _konfirmasiHapusItem(controller, index, item),
                                child: Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: NeoColors.red,
                                    border: Border.all(
                                      color: NeoColors.black,
                                      width: NeoTheme.borderWidth,
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.delete,
                                    color: NeoColors.white,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
            ),
            const SizedBox(height: 20),
            NeoButton(
              key: const Key('buttonHapusSemuaBawah'),
              label: 'HAPUS SEMUA RIWAYAT',
              icon: Icons.delete_sweep,
              color: NeoColors.red,
              foregroundColor: NeoColors.white,
              onPressed: () => _konfirmasiHapusSemua(controller),
            ),
          ],
        ),
      ),
    );
  }

  // ---------- Proses hitung + validasi ----------
  /// Menjalankan perhitungan. Bila input kosong/tidak valid, muncul alert
  /// pop-up. Bila perhitungan berhasil, form otomatis dikosongkan.
  void _prosesHitung(KalkulatorController controller) {
    // Validasi input form.
    final valid = _formKey.currentState?.validate() ?? false;

    if (!valid) {
      // Susun pesan alert sesuai kolom mana yang bermasalah.
      controller.pesanValidasi.value = _pesanErrorInput(controller);
      _tampilkanAlertValidasi(controller);
      return;
    }

    // Menjalankan perhitungan. Bila gagal (mis. pembagian dengan nol),
    // alert error ditampilkan dan form tidak dikosongkan.
    final sukses = controller.hitung();
    if (!sukses) {
      _tampilkanAlertValidasi(controller);
      return;
    }

    // Perhitungan berhasil: form otomatis dikosongkan.
    _formKey.currentState?.reset();
    controller.resetForm();
  }

  // ---------- Alert validasi ----------

  /// Menyusun pesan error sesuai input yang bermasalah.
  String _pesanErrorInput(KalkulatorController controller) {
    final pertama = controller.angkaPertama.value.trim();
    final kedua = controller.angkaKedua.value.trim();

    if (pertama.isEmpty) {
      return 'Angka pertama tidak boleh kosong.';
    }
    if (!KalkulatorController.isAngkaValid(pertama)) {
      return 'Angka pertama harus berupa angka yang valid.';
    }
    if (kedua.isEmpty) {
      return 'Angka kedua tidak boleh kosong.';
    }
    if (!KalkulatorController.isAngkaValid(kedua)) {
      return 'Angka kedua harus berupa angka yang valid.';
    }
    return 'Pastikan kedua kolom angka sudah diisi dengan angka yang valid.';
  }

  /// Menampilkan pop-up alert ketika input tidak valid.
  Future<void> _tampilkanAlertValidasi(KalkulatorController controller) {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: NeoColors.red,
                        border: Border.all(
                          color: NeoColors.black,
                          width: NeoTheme.borderWidth,
                        ),
                      ),
                      child: const Icon(
                        Icons.warning_amber_rounded,
                        color: NeoColors.white,
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'INPUT TIDAK VALID',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          color: NeoColors.black,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                NeoBox(
                  color: NeoColors.cream,
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    controller.pesanValidasi.value.isEmpty
                        ? 'Pastikan kedua kolom angka sudah diisi dengan angka '
                              'yang valid.'
                        : controller.pesanValidasi.value,
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      color: NeoColors.black,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                NeoButton(
                  key: const Key('buttonTutupAlert'),
                  label: 'OK, SAYA MENGERTI',
                  color: NeoColors.yellow,
                  onPressed: () => Navigator.pop(dialogContext),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ---------- Konfirmasi hapus satu item riwayat ----------

  /// Menampilkan dialog konfirmasi sebelum menghapus satu item riwayat,
  /// agar pengguna tidak salah menghapus data.
  Future<void> _konfirmasiHapusItem(
    KalkulatorController controller,
    int index,
    Kalkulasi item,
  ) async {
    final konfirmasi = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: NeoColors.red,
                        border: Border.all(
                          color: NeoColors.black,
                          width: NeoTheme.borderWidth,
                        ),
                      ),
                      child: const Icon(
                        Icons.delete_forever,
                        color: NeoColors.white,
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'HAPUS RIWAYAT?',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          color: NeoColors.black,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                NeoBox(
                  color: NeoColors.cream,
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    '${item.ringkasan}\n\n${item.keterangan}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      color: NeoColors.black,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: NeoButton(
                        key: const Key('buttonBatalHapusItem'),
                        label: 'BATAL',
                        color: NeoColors.grey,
                        onPressed: () => Navigator.pop(dialogContext, false),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: NeoButton(
                        key: const Key('buttonKonfirmasiHapusItem'),
                        label: 'HAPUS',
                        color: NeoColors.red,
                        foregroundColor: NeoColors.white,
                        onPressed: () => Navigator.pop(dialogContext, true),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );

    // Riwayat hanya dihapus bila pengguna mengonfirmasi.
    if (konfirmasi == true) {
      controller.hapusItem(index);
    }
  }

  // ---------- Dialog konfirmasi hapus semua riwayat ----------
  Future<void> _konfirmasiHapusSemua(KalkulatorController controller) async {
    final konfirmasi = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'HAPUS SEMUA RIWAYAT?',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: NeoColors.black,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Seluruh riwayat perhitungan akan dihapus. Lanjutkan?',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: NeoColors.black,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: NeoButton(
                        label: 'BATAL',
                        color: NeoColors.grey,
                        onPressed: () => Navigator.pop(dialogContext, false),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: NeoButton(
                        label: 'HAPUS',
                        color: NeoColors.red,
                        foregroundColor: NeoColors.white,
                        onPressed: () => Navigator.pop(dialogContext, true),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );

    if (konfirmasi == true) {
      controller.hapusSemua();
    }
  }

  String _labelOperasi(Operasi operasi) {
    switch (operasi) {
      case Operasi.tambah:
        return 'Penjumlahan (+)';
      case Operasi.kurang:
        return 'Pengurangan (-)';
      case Operasi.kali:
        return 'Perkalian (×)';
      case Operasi.bagi:
        return 'Pembagian (÷)';
    }
  }

  /// Warna aksen untuk tiap jenis operasi.
  Color _warnaOperasi(Operasi operasi) {
    switch (operasi) {
      case Operasi.tambah:
        return NeoColors.green;
      case Operasi.kurang:
        return NeoColors.pink;
      case Operasi.kali:
        return NeoColors.purple;
      case Operasi.bagi:
        return NeoColors.blue;
    }
  }
}
