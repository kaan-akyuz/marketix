import 'dart:io';
import 'package:marketix/urun_ekle.dart';

void urunSil() {
  if (urunAdlari.isEmpty) {
    print("\nSilinecek ürün yok.");
    return;
  }

  print("\n=== ÜRÜN SİLME ===\n");

  while (true) {
    for (int i = 0; i < urunAdlari.length; i++) {
      print(
        "${i + 1} - ${urunAdlari[i]} | ${urunFiyatlari[i]} TL | Stok: ${urunStoklari[i]} | Kategori: ${urunKatogorileri[i]}",
      );
    }

    print("\nSilmek istediğiniz ürün numarasını giriniz:");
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
    String silinenUrun = urunAdlari[index];

    urunAdlari.removeAt(index);
    urunFiyatlari.removeAt(index);
    urunStoklari.removeAt(index);
    urunKatogorileri.removeAt(index);

    print("\n$silinenUrun başarıyla silindi.");

    print("Başka bir ürün silmek istiyor musunuz? (E/H)");
    String? devam = stdin.readLineSync();
    if (devam == null || devam.toUpperCase() != "E") {
      print("Ürün silme işlemi tamamlandı.");
      break;
    } 
  }
}
