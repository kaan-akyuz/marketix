import 'package:marketix/urun_ekle.dart';
import 'dart:io';

void kategoriIslemleri() {
  print("=== KATEGORİ LİSTELE ===");
  print("");

  for (int i = 0; i < urunAdlari.length; i++) {
    print("Ürün No: ${i + 1}");
    print("Kategori : ${urunKatogorileri[i]}");
    print("-----------------------------");
  }

  print("Listelemekk İstediğiniz Kategorinin Numarasını Giriniz: ");
  int secim = int.parse(stdin.readLineSync()!);
  print("=== ${urunKatogorileri[secim - 1]} KATEGORİSİNDEKİ ÜRÜNLER ===");
  print("");
  for (int i = 0; i < urunAdlari.length; i++) {
    if (urunKatogorileri[i] == urunKatogorileri[secim - 1]) {
      print("Ürün No: ${i + 1}");
      print("Ürün Adı: ${urunAdlari[i]}");
      print("Kategori : ${urunKatogorileri[i]}");
      print("Fiyat: ${urunFiyatlari[i]} TL");
      print("Stok: ${urunStoklari[i]} adet");
      print("-----------------------------");
    }
  }
}
