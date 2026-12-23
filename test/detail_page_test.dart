import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:prak_m9/main.dart';
import 'package:prak_m9/pages/detail_page.dart';

void main() {
  testWidgets('Tombol kembali langsung berfungsi saat snackbar masih tampil', (
    tester,
  ) async {
    // Ukuran layar HP 360 x 800.
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const PrakM9App());
    await tester.pumpAndSettle();

    // 10 + 0.3333333333 menghasilkan nilai panjang pada halaman Detail.
    await tester.enterText(find.byKey(const Key('fieldAngkaPertama')), '10');
    await tester.enterText(
      find.byKey(const Key('fieldAngkaKedua')),
      '0.3333333333',
    );
    await tester.tap(find.byKey(const Key('buttonHitung')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    await tester.tap(find.text('10 + 0.3333333333 = 10.3333333333'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    // Halaman Detail terbuka, snackbar masih tampil, dan tidak ada overflow.
    expect(find.byType(DetailPage), findsOneWidget);
    expect(Get.isSnackbarOpen, isTrue);
    expect(tester.takeException(), isNull);

    // Menggulir halaman sampai tombol kembali tersedia.
    await tester.drag(find.byType(ListView).last, const Offset(0, -600));
    await tester.pump();
    expect(Get.isSnackbarOpen, isTrue);

    // Snackbar dapat menutupi tombol, sehingga onTap dipanggil langsung.
    final tombol = tester.widget<GestureDetector>(
      find.descendant(
        of: find.byKey(const Key('buttonKembali')),
        matching: find.byType(GestureDetector),
      ),
    );
    tombol.onTap!();
    await tester.pumpAndSettle();

    expect(find.byType(DetailPage), findsNothing);
    expect(Get.isSnackbarOpen, isFalse);
  });
}
