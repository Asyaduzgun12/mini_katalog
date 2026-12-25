# Mini Katalog Uygulaması (Flutter)

TNC Group Software Persona 4. Hafta **Mobil Uygulama Geliştirme (Android / iOS)** eğitimi kapsamında Flutter ve Dart kullanılarak geliştirilmiş ürün katalog ve sepet simülasyonu uygulamasıdır.

## Özellikler

- **Discover (Ana Ekran):** Kampanya banner alanı, gerçek zamanlı ürün/kategori arama, kategori filtreleme çipleri ve 2 sütunlu `GridView` ürün listesi.
- **Ürün Detay Ekranı:** `Navigator` ve `Route Arguments` ile dinamik veri aktarımı, ürün açıklaması, teknik özellikler tablosu ve sepete ekleme.
- **Sepet Yönetimi (Dolu & Boş Durum):** `setState` tabanlı merkezi sepet durumu yönetimi, adet artırma/azaltma, toplam tutar hesabı, sipariş tamamlama (Checkout) simülasyonu ve boş sepet görünümü.
- **Yerel JSON Veri Katmanı:** `assets/products.json` üzerinden `Product.fromJson` / `toJson` model dönüşümü ile ürün verilerinin yüklenmesi.

## Ekran Görüntüleri

| Discover (Ana Sayfa) | Ürün Detay | Dolu Sepet | Boş Sepet |
| :---: | :---: | :---: | :---: |
| ![Discover](screenshots/1_discover.png) | ![Ürün Detay](screenshots/2_detail.png) | ![Dolu Sepet](screenshots/3_cart_filled.png) | ![Boş Sepet](screenshots/4_cart_empty.png) |

## Kullanılan Teknolojiler

- **Flutter SDK:** 3.50.3 (Channel stable)
- **Dil:** Dart
- **UI Kütüphanesi:** `package:flutter/material.dart` (Material 3)

## Çalıştırma Adımları

Projeyi yerel ortamınızda çalıştırmak için aşağıdaki adımları izleyebilirsiniz:

1. Depoyu bilgisayarınıza klonlayın:
   ```bash
   git clone [https://github.com/Asyaduzgun12/mini_katalog.git](https://github.com/Asyaduzgun12/mini_katalog.git)
   ```
2. Proje dizinine geçin:
   ```bash
   cd mini_katalog
   ```
3. Gerekli bağımlılıkları yükleyin:
   ```bash
   flutter pub get
   ```
4. Bağlı bir Android emülatörünü veya fiziksel cihazı başlatın.
5. Uygulamayı çalıştırın:
   ```bash
   flutter run
   ```

## Proje Klasör Yapısı

```text
mini_katalog/
├── assets/
│   └── products.json
├── lib/
│   ├── data/
│   │   └── product_repository.dart
│   ├── models/
│   │   └── product.dart
│   ├── screens/
│   │   ├── cart_screen.dart
│   │   ├── detail_screen.dart
│   │   └── home_screen.dart
│   └── main.dart
├── screenshots/
│   ├── 1_discover.png
│   ├── 2_detail.png
│   ├── 3_cart_filled.png
│   └── 4_cart_empty.png
└── pubspec.yaml
```
