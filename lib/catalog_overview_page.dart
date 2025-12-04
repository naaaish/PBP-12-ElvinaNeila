import 'package:flutter/material.dart';
import 'dart:io';

import 'item_model.dart';
import 'add_item_page.dart';
import 'item_detail_page.dart';

class CatalogOverviewPage extends StatefulWidget {
  const CatalogOverviewPage({super.key});

  @override
  State<CatalogOverviewPage> createState() => _CatalogOverviewPageState();
}

class _CatalogOverviewPageState extends State<CatalogOverviewPage> {
  // List untuk menyimpan data item di memori
  final List<CatalogItem> _itemsList = [];

  // Warna kustom sesuai gambar UI
  final Color _backgroundColor = const Color(0xFFF7F9FC); // Abu-abu sangat muda
  final Color _searchBarColor = const Color(0xFFEBF6F8); // Biru muda pudar
  final Color _tealColor = const Color(0xFF4B9DA3); // Warna teks lokasi
  final Color _fabColor = const Color(0xFF4FD1E6); // Warna tombol + (Cyan)

  void _navigateToAddItem() async {
    final newItem = await Navigator.push<CatalogItem>(
      context,
      MaterialPageRoute(builder: (context) => const AddItemPage()),
    );

    if (newItem != null) {
      setState(() {
        _itemsList.add(newItem);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${newItem.name} berhasil ditambahkan!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      // --- APP BAR ---
      appBar: AppBar(
        backgroundColor: _backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.black),
          onPressed: () {},
        ),
        title: const Text(
          'My Items',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w900, // Bold tebal
            fontSize: 22,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.tune, color: Colors.black), // Ikon filter
            onPressed: () {},
          ),
        ],
      ),

      // --- BODY ---
      body: Column(
        children: [
          // 1. Search Bar Area
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: _searchBarColor,
                borderRadius: BorderRadius.circular(15),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  icon: Icon(Icons.search, color: Colors.blueGrey),
                  hintText: 'Search for an item...',
                  hintStyle: TextStyle(color: Colors.blueGrey),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),

          // 2. Grid List Area
          Expanded(
            child: _itemsList.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.inventory_2_outlined, size: 60, color: Colors.grey[400]),
                  const SizedBox(height: 10),
                  Text(
                    'No items yet.',
                    style: TextStyle(color: Colors.grey[500]),
                  ),
                ],
              ),
            )
                : GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 2 Kolom
                crossAxisSpacing: 15, // Jarak horizontal antar kartu
                mainAxisSpacing: 15, // Jarak vertikal antar kartu
                childAspectRatio: 0.75, // Mengatur tinggi kartu (agar agak memanjang ke bawah)
              ),
              itemCount: _itemsList.length,
              itemBuilder: (context, index) {
                final item = _itemsList[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ItemDetailPage(item: item),
                      ),
                    );
                  },
                  // --- ITEM CARD ---
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.05),
                          spreadRadius: 1,
                          blurRadius: 5,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Gambar Item
                        Expanded(
                          flex: 3, // Mengambil porsi lebih besar
                          child: Padding(
                            padding: const EdgeInsets.all(8.0), // Padding di sekitar foto
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.file(
                                File(item.imagePath),
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        // Teks Info
                        Expanded(
                          flex: 1,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  item.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: Colors.black87,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item.location, // Lokasi (misal: Closet)
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: _tealColor, // Warna Teal sesuai gambar
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      // --- FAB (Tombol Tambah) ---
      floatingActionButton: SizedBox(
        width: 65,
        height: 65,
        child: FloatingActionButton(
          onPressed: _navigateToAddItem,
          backgroundColor: _fabColor, // Warna Cyan
          elevation: 4,
          shape: const CircleBorder(), // Membuat bulat sempurna
          child: const Icon(Icons.add, size: 32, color: Colors.white),
        ),
      ),
    );
  }
}