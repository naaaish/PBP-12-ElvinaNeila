// File: lib/main.dart

import 'package:flutter/material.dart';
import 'catalog_overview_page.dart';

void main() {
  // Wajib untuk inisialisasi plugin kamera yang benar
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Katalog Barang',
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
      home: const CatalogOverviewPage(), // Mengarahkan ke halaman utama katalog
      debugShowCheckedModeBanner: false,
    );
  }
}