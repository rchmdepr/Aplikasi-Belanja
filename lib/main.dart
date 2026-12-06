// Langkah 4 — Mendaftarkan Provider
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/cart_provider.dart';
import 'screens/cart_screen.dart';
import 'screens/catalog_screen.dart';

void main() {
  runApp(
    // Bungkus aplikasi agar CartProvider bisa diakses dari semua halaman.
    ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const accentColor = Color(0xFF176B5B);

    return MaterialApp(
      title: 'Nusa Store',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: accentColor,
          primary: accentColor,
          surface: const Color(0xFFF7F8F6),
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F8F6),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF7F8F6),
          foregroundColor: Color(0xFF172321),
          elevation: 0,
          centerTitle: false,
        ),
        snackBarTheme: SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
          backgroundColor: const Color(0xFF172321),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      home: const CatalogScreen(),
      routes: {'/cart': (context) => const CartScreen()},
    );
  }
}

// TODO(Tugas 4 - nilai tambahan): Refactoring challenge.
// Buat ulang aplikasi yang sama dengan Riverpod, Bloc, atau GetX
// (sebaiknya di branch/proyek terpisah), lalu bandingkan di laporan.
