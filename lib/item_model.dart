// File: lib/item_model.dart

class CatalogItem {
  final String name;
  final String location; // Lokasi penyimpanan: "Kotak Merah"
  final String description;
  final String imagePath; // Path lokal file foto

  CatalogItem({
    required this.name,
    required this.location,
    required this.description,
    required this.imagePath,
  });
}