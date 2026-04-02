import 'dart:io';
import 'package:marketix/urun_ekle.dart';

double kasaToplam = 0;

void satisYap() {
  if (urunAdlari.isEmpty) {
    print("\nSatılacak ürün yok.");
    return;
  }
  print("\n=== SATIŞ YAPMA ===\n");

  while (true) {
    for (int i = 0; i < urunAdlari.length; i++) {
      print(
        "${i + 1} - ${urunAdlari[i]} | ${urunFiyatlari[i]} TL | Stok: ${urunStoklari[i]} | Kategori: ${urunKatogorileri[i]}",
      );
    }

    print("\nSatış yapmak istediğiniz ürün numarasını giriniz:");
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

    print("\n${urunAdlari[index]} ürününün satış miktarını giriniz:");
    String? satisinput = stdin.readLineSync();
    int? yeniStok = int.tryParse(satisinput ?? "");

    if (yeniStok == null) {
      print("Lütfen geçerli bir satış miktarı gir.");
      return;
    }

    if (yeniStok < 0) {
      print("Satış miktarı 0'dan küçük olamaz.");
      return;
    }

    int eskiStok = urunStoklari[index];
    if (yeniStok > eskiStok) {
      print("Yeterli stok yok. Mevcut stok: $eskiStok");
      return;
    }
    int stokKalan = eskiStok - yeniStok;
    urunStoklari[index] = stokKalan;
    kasaToplam += urunFiyatlari[index] * yeniStok;
    print(
      "\n${urunAdlari[index]} ürününden $yeniStok adet satıldı. Kalan stok: $stokKalan",
    );

    print("Yeni satış Yapmak İstiyor musunuz? (E/H)");
    String? devam = stdin.readLineSync();
    if (devam == null || devam.toUpperCase() != "E") {
      print("Satış işlemi tamamlandı.");
      break;
    }
  }
}
