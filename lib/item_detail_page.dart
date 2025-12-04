import 'package:flutter/material.dart';
import 'dart:io';

import 'item_model.dart';

class ItemDetailPage extends StatelessWidget {
  final CatalogItem item;

  const ItemDetailPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    // Definisi Warna sesuai Desain
    final Color backgroundColor = const Color(0xFFF7F9FC); // Abu muda
    final Color cardColor = Colors.white;
    final Color iconColor = const Color(0xFF2D3A4B); // Hitam keabuan
    final Color deleteColor = const Color(0xFFE57373); // Merah pudar

    return Scaffold(
      backgroundColor: backgroundColor,

      // --- APP BAR ---
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: iconColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          item.name,
          style: TextStyle(
            color: iconColor,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        actions: [
          // Tombol Edit (Pensil)
          IconButton(
            icon: Icon(Icons.edit, color: iconColor),
            onPressed: () {
              // Logika edit bisa ditambahkan nanti
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Edit feature coming soon!')),
              );
            },
          ),
          // Tombol Delete (Sampah Merah)
          Container(
            margin: const EdgeInsets.only(right: 10),
            child: IconButton(
              icon: Icon(Icons.delete, color: deleteColor),
              onPressed: () {
                // Logika delete bisa ditambahkan nanti
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Delete feature coming soon!')),
                );
              },
            ),
          ),
        ],
      ),

      // --- BODY ---
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. IMAGE SECTION
            Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Container(
                  height: 350, // Tinggi gambar besar
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.file(
                      File(item.imagePath),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // Indikator Titik (Dots) - Simulasi UI
                Padding(
                  padding: const EdgeInsets.only(bottom: 15.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildDot(isActive: true),
                      _buildDot(isActive: false),
                      _buildDot(isActive: false),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 2. TITLE CARD
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.05),
                    spreadRadius: 1,
                    blurRadius: 5,
                  ),
                ],
              ),
              child: Text(
                item.name,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800, // Extra Bold
                  color: iconColor,
                ),
              ),
            ),

            const SizedBox(height: 15),

            // 3. DESCRIPTION CARD
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.05),
                    spreadRadius: 1,
                    blurRadius: 5,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Judul Section
                  Text(
                    'Description',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: iconColor,
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Isi Deskripsi
                  Text(
                    item.description.isNotEmpty
                        ? item.description
                        : 'No description provided.',
                    style: const TextStyle(
                      fontSize: 15,
                      height: 1.6, // Jarak antar baris agar nyaman dibaca
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 20),
                  const Divider(),
                  const SizedBox(height: 10),

                  // Lokasi (Tambahan agar data tidak hilang, meski UI fokus deskripsi)
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 20, color: Colors.grey[400]),
                      const SizedBox(width: 8),
                      Text(
                        'Location: ',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[600],
                        ),
                      ),
                      Text(
                        item.location,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: iconColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Spacer bawah agar bisa discroll lebih leluasa
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // Helper Widget untuk membuat titik indikator (Carousel Dots)
  Widget _buildDot({required bool isActive}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 8,
      width: 8,
      decoration: BoxDecoration(
        color: isActive ? Colors.white : Colors.white.withOpacity(0.5),
        shape: BoxShape.circle,
      ),
    );
  }
}