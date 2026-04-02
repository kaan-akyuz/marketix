import 'package:marketix/urun_ekle.dart';

void dusukStokUyarisi() {
  print("=== DÜŞÜK STOK UYARISI ===");
  print("  ");
    for (int i = 0; i < urunAdlari.length; i++) {
        if (urunStoklari[i] < 5) {
        print(
            "Dikkat! ${urunAdlari[i]} adlı ürünün stok sayısı düşük: ${urunStoklari[i]} adet kaldı.",
        );
        }
    }
}