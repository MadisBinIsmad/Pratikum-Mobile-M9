import 'package:flutter_test/flutter_test.dart';
import 'package:prak_m9/model/kalkulasi.dart';

void main() {
  test('formatAngka menampilkan angka desimal dan angka besar dengan benar', () {
    expect(Kalkulasi.formatAngka(0.1 + 0.2), '0.3');
    expect(Kalkulasi.formatAngka(10 / 3), '3.33333333333');
    expect(Kalkulasi.formatAngka(-2.5), '-2.5');
    expect(Kalkulasi.formatAngka(-0.0), '0');
    expect(
      Kalkulasi.formatAngka(9999999999.0 * 9999999999.0),
      '99999999980000000000',
    );
  });
}
