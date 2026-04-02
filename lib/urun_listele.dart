import 'package:marketix/urun_ekle.dart';

void urunListele() {
  if (urunAdlari.isEmpty) {
    print("\nListelenecek ürün yok.");
  } else {
    print("\n=== ÜRÜN LİSTESİ ===\n");

    for (int i = 0; i < urunAdlari.length; i++) {
      print("Ürün No: ${i + 1}");
      print("Ad       : ${urunAdlari[i]}");
      print("Fiyat    : ${urunFiyatlari[i]} TL");
      print("Stok     : ${urunStoklari[i]}");
      print("Kategori : ${urunKatogorileri[i]}");
      print("-----------------------------");
    }
  }
}
