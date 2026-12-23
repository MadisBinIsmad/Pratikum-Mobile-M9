import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'pages/home_page.dart';
import 'theme/neubrutal_theme.dart';

void main() {
  runApp(const PrakM9App());
}

class PrakM9App extends StatelessWidget {
  const PrakM9App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Kalkulator Sederhana',
      debugShowCheckedModeBanner: false,
      theme: NeoTheme.build(),
      home: const HomePage(),
    );
  }
}
