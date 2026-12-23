enum Operasi { tambah, kurang, kali, bagi }

class Kalkulasi {
  final double angkaPertama;
  final double angkaKedua;
  final Operasi operasi;
  final double hasil;

  const Kalkulasi({
    required this.angkaPertama,
    required this.angkaKedua,
    required this.operasi,
    required this.hasil,
  });
  String get symbol {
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

  String get namaOperasi {
    switch (operasi) {
      case Operasi.tambah:
        return 'penjumlahan';
      case Operasi.kurang:
        return 'pengurangan';
      case Operasi.kali:
        return 'perkalian';
      case Operasi.bagi:
        return 'pembagian';
    }
  }

  String get ringkasan {
    return '${formatAngka(angkaPertama)} $symbol ${formatAngka(angkaKedua)}'
        ' = ${formatAngka(hasil)}';
  }

  String get keterangan {
    return 'Hasil $namaOperasi antara ${formatAngka(angkaPertama)} dan'
        ' ${formatAngka(angkaKedua)} adalah ${formatAngka(hasil)}';
  }

  static String formatAngka(double nilai) {
    if (nilai == 0) {
      return '0';
    }
    final bulat = nilai == nilai.roundToDouble();
    final angka = bulat ? nilai : double.parse(nilai.toStringAsPrecision(12));
    return angka.toString().replaceFirst(RegExp(r'\.0$'), '');
  }
}
