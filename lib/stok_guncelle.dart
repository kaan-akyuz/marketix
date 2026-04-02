import 'package:marketix/urun_ekle.dart';
import 'dart:io';

void stokGuncelle() {
  if (urunAdlari.isEmpty) {
    print("\nGüncellenecek ürün yok.");
    return;
  }

  print("\n=== STOK GÜNCELLEME ===\n");

  while (true) {
    for (int i = 0; i < urunAdlari.length; i++) {
      print(
        "${i + 1} - ${urunAdlari[i]} | ${urunFiyatlari[i]} TL | Stok: ${urunStoklari[i]} | Kategori: ${urunKatogorileri[i]}",
      );
    }

    print("\nGüncellemek istediğiniz ürün numarasını giriniz:");
    String? input = stdin.readLineSync();
    int? secim = int.tryParse(input ?? "");

    if (secim == null) {
      print("Lütfen geçerli bir sayı gir.");
      return;
    }

    if (secim < 1 || secim > urunAdlari.length) {
      print("Geçersiz ürün numarası girdin.");
      return;
    }

    int index = secim - 1;

    print("\n${urunAdlari[index]} ürününün yeni stok miktarını giriniz:");
    String? stokInput = stdin.readLineSync();
    int? yeniStok = int.tryParse(stokInput ?? "");

    if (yeniStok == null) {
      print("Lütfen geçerli bir stok değeri gir.");
      return;
    }

    if (yeniStok < 0) {
      print("Stok miktarı 0'dan küçük olamaz.");
      return;
    }

    int eskiStok = urunStoklari[index];
    urunStoklari[index] = yeniStok;

    print(
      "\n${urunAdlari[index]} ürününün stoğu $eskiStok'den $yeniStok'e güncellendi.",
    );

    print("Başka bir ürünün stokunu güncellemek istiyor musunuz? (E/H)");
    String? devam = stdin.readLineSync();
    if (devam == null || devam.toUpperCase() != "E") {
      print("Stok güncelleme işlemi tamamlandı.");
      break;
    }
  }
}
