import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../models/product.dart';

class ProductRepository {
  static Future<List<Product>> loadProducts() async {
    try {
      final String jsonString =
          await rootBundle.loadString('assets/products.json');
      final List<dynamic> decoded = json.decode(jsonString) as List<dynamic>;
      return decoded
          .map((item) => Product.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return fallbackProducts;
    }
  }

  static const List<Product> fallbackProducts = [
    Product(
      id: 1,
      name: 'AirPods Pro (2. Nesil)',
      tagline: 'Adaptif Şeffaf Mod ve Aktif Gürültü Engelleme',
      price: 8499.00,
      category: 'Ses & Kulaklık',
      imageUrl: '',
      description:
          'H2 çip ile güçlendirilmiş yeni nesil kablosuz kulaklık. Kişiselleştirilmiş Uzamsal Ses ve MagSafe şarj kutusu ile 30 saate kadar dinleme süresi sunar.',
      specs: {
        'Çip': 'Apple H2',
        'Pil Ömrü': '6 Saat (Kutu ile 30 Saat)',
        'Bağlantı': 'Bluetooth 5.3 / USB-C',
      },
    ),
    Product(
      id: 2,
      name: 'HomePod mini',
      tagline: 'Odayı Dolduran 360 Derece Akustik Ses',
      price: 4299.00,
      category: 'Akıllı Hoparlör',
      imageUrl: '',
      description:
          'Kompakt boyutuna rağmen derin baslar ve kristal netliğinde tizler sunan akıllı hoparlör.',
      specs: {
        'Ses': '360° Akustik Dalga Kılavuzu',
        'Asistan': 'Siri Akıllı Ev Kontrolü',
        'Bağlantı': 'Wi-Fi 802.11n / Thread',
      },
    ),
  ];
}