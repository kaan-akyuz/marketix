import 'dart:io';
import 'package:marketix/urun_ekle.dart';
import 'package:marketix/urun_listele.dart';
import 'package:marketix/urun_sil.dart';
import 'package:marketix/stok_guncelle.dart';
import 'package:marketix/satis_yap.dart';
import 'package:marketix/kasa_durumu.dart';
import 'package:marketix/dusuk_stok_uyarisi.dart';
import 'package:marketix/kategori_islemleri.dart';
import 'package:marketix/raporlar.dart';

void anaMenu() {
  int secim;

  print("====================");
  print("MARKETİX");
  print("Mini Market Yönetim Sistemi");
  print("====================");

  while (true) {
    print("1. Ürün Ekle");
    print("2. Ürünleri Listele");
    print("3. Ürün Sil");
    print("4. Stok Güncelle");
    print("5. Satış Yap");
    print("6. Kasa Durumu");
    print("7. Düşük Stok Uyarısı");
    print("8. Katogori İşlemleri");
    print("9. Raporlar");
    print("0. Çıkış");

    print("     ");

    print("Seçim");

    secim = int.parse(stdin.readLineSync()!);

    switch (secim) {
      case 1:
        urunEkle();
      case 2:
        urunListele();
      case 3:
        urunSil(); 
      case 4:
        stokGuncelle();
      case 5:
        satisYap();
      case 6:
        kasaDurumu();
      case 7:
        dusukStokUyarisi();
      case 8:
        kategoriIslemleri();
      case 9:
        raporlar();
      case 0:
        print("Çıkış yapılıyor...");
        exit(0);
      default:
        print("Hatalı Giriş Yaptınız!");
    }
  }
}
