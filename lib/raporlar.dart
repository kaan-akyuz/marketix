import 'package:marketix/urun_ekle.dart';
import 'package:marketix/satis_yap.dart';

double toplamStokDegeri = 0.0;

void raporlar() {

   for (int i = 0; i < urunAdlari.length; i++) {
    toplamStokDegeri += urunFiyatlari[i] * urunStoklari[i];
  }

  print("=== RAPORLAR ===");
  print(" ");
  print("Toplam Ürün Sayısı: ${urunAdlari.length}");
  print("-----------------------------");

  print("Toplam Kategori Sayısı: ${urunKatogorileri.toSet().length}");
  print("-----------------------------");

  for (int i = 0; i < urunAdlari.length; i++) {
    toplamStokDegeri += urunFiyatlari[i] * urunStoklari[i];
  }
  print("Toplam Stok Değeri: $toplamStokDegeri TL");
  print("-----------------------------");

  print("Kasa Toplamı: $kasaToplam TL");
  print("-----------------------------");

  print("Toplam Stok Değeri: $toplamStokDegeri TL");

  print("");

  
  
}
