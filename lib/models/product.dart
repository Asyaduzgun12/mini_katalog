import 'package:flutter/material.dart';

class Product {
  final int id;
  final String name;
  final String tagline;
  final double price;
  final String category;
  final String imageUrl;
  final String description;
  final Map<String, String> specs;

  const Product({
    required this.id,
    required this.name,
    required this.tagline,
    required this.price,
    required this.category,
    required this.imageUrl,
    required this.description,
    required this.specs,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    final rawSpecs = json['specs'] as Map<String, dynamic>? ?? {};
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      tagline: json['tagline'] as String? ?? '',
      price: (json['price'] as num).toDouble(),
      category: json['category'] as String? ?? 'Genel',
      imageUrl: json['imageUrl'] as String? ?? '',
      description: json['description'] as String? ?? '',
      specs: rawSpecs.map((key, value) => MapEntry(key, value.toString())),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'tagline': tagline,
      'price': price,
      'category': category,
      'imageUrl': imageUrl,
      'description': description,
      'specs': specs,
    };
  }

  IconData get fallbackIcon {
    switch (id) {
      case 1:
        return Icons.headphones_rounded;
      case 2:
        return Icons.speaker_rounded;
      case 3:
        return Icons.tablet_mac_rounded;
      case 4:
        return Icons.laptop_mac_rounded;
      case 5:
        return Icons.watch_rounded;
      case 6:
        return Icons.charging_station_rounded;
      default:
        return Icons.devices_other_rounded;
    }
  }
}