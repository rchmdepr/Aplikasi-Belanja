// Langkah 5 — Halaman Katalog
// Memakai context.read karena hanya memanggil addItem,
// tanpa perlu dibangun ulang saat data berubah.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../models/item.dart';
import '../providers/cart_provider.dart';

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  static const _ink = Color(0xFF172321);
  static const _muted = Color(0xFF7D8985);
  static const _accent = Color(0xFF176B5B);

  static const List<Item> catalog = [
    Item(name: 'Laptop', price: 10000000),
    Item(name: 'Mouse', price: 200000),
    Item(name: 'Keyboard', price: 500000),
  ];

  @override
  Widget build(BuildContext context) {
    final rupiah = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: _accent,
                borderRadius: BorderRadius.circular(13),
              ),
              child: const Icon(
                Icons.shopping_bag_outlined,
                color: Colors.white,
                size: 21,
              ),
            ),
            const SizedBox(width: 11),
            const Text(
              'nusa.',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.8,
              ),
            ),
          ],
        ),
        actions: [
          Consumer<CartProvider>(
            builder: (context, cart, child) => Padding(
              padding: const EdgeInsets.only(right: 16),
              child: IconButton(
                tooltip: 'Buka keranjang',
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: _ink,
                  fixedSize: const Size(46, 46),
                ),
                onPressed: () => Navigator.pushNamed(context, '/cart'),
                icon: Badge(
                  isLabelVisible: cart.items.isNotEmpty,
                  label: Text('${cart.items.length}'),
                  child: const Icon(Icons.shopping_cart),
                ),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          const Text(
            'SELAMAT DATANG',
            style: TextStyle(
              color: _muted,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Temukan perangkat\nuntuk ide besarmu.',
            style: TextStyle(
              color: _ink,
              fontSize: 29,
              height: 1.12,
              fontWeight: FontWeight.w800,
              letterSpacing: -1,
            ),
          ),
          const SizedBox(height: 22),
          Container(
            height: 154,
            padding: const EdgeInsets.all(21),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF176B5B), Color(0xFF104B43)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Stack(
              children: [
                Positioned(
                  right: -2,
                  bottom: -16,
                  child: Icon(
                    Icons.devices_rounded,
                    size: 116,
                    color: Colors.white.withValues(alpha: 0.13),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.17),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'PILIHAN MINGGU INI',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Teknologi hebat,\nharga bersahabat.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        height: 1.2,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                'Produk pilihan',
                style: TextStyle(
                  color: _ink,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
              Text(
                '${catalog.length} produk',
                style: const TextStyle(
                  color: _muted,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...catalog.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _ProductCard(
                item: item,
                formattedPrice: rupiah.format(item.price),
                onAdd: () {
                  context.read<CartProvider>().addItem(item);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${item.name} ditambahkan!')),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({
    required this.item,
    required this.formattedPrice,
    required this.onAdd,
  });

  final Item item;
  final String formattedPrice;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final (icon, background, foreground) = switch (item.name) {
      'Laptop' => (
        Icons.laptop_mac_rounded,
        const Color(0xFFE7F0ED),
        const Color(0xFF176B5B),
      ),
      'Mouse' => (
        Icons.mouse_rounded,
        const Color(0xFFF1ECFA),
        const Color(0xFF7657A5),
      ),
      _ => (
        Icons.keyboard_rounded,
        const Color(0xFFFFF1E5),
        const Color(0xFFB36B2C),
      ),
    };

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFEEF0ED)),
      ),
      child: Row(
        children: [
          Container(
            width: 68,
            height: 68,
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(17),
            ),
            child: Icon(icon, size: 32, color: foreground),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: const TextStyle(
                    color: CatalogScreen._ink,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Perangkat pilihan',
                  style: TextStyle(color: CatalogScreen._muted, fontSize: 11),
                ),
                const SizedBox(height: 7),
                Text(
                  formattedPrice,
                  style: const TextStyle(
                    color: CatalogScreen._accent,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          IconButton.filled(
            tooltip: 'Tambah ${item.name} ke keranjang',
            onPressed: onAdd,
            style: IconButton.styleFrom(
              backgroundColor: CatalogScreen._accent,
              foregroundColor: Colors.white,
              fixedSize: const Size(42, 42),
            ),
            icon: const Icon(Icons.add, size: 20),
          ),
        ],
      ),
    );
  }
}
