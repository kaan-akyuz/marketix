import 'dart:io';
import 'dart:convert';

  List<String> urunAdlari = [];
  List<double> urunFiyatlari = [];
  List<int> urunStoklari = [];
  List<String> urunKatogorileri = [];

void urunEkle() {


  String urunAdi, urunKatogori;
  int urunStok;
  double urunFiyat;
  print("\n=== ÜRÜN EKLEME ===\n");
  print("Ürün Adını Giriniz: ");
  urunAdi = utf8.decode(stdin.readLineSync()!.codeUnits);
  print("Ürün Fiyatını Giriniz: ");
  urunFiyat = double.parse(stdin.readLineSync()!);
  print("Ürün Katogorisini Giriniz: ");
  urunKatogori = utf8.decode(stdin.readLineSync()!.codeUnits);
  print("Ürün Stok Sayısını Giriniz: ");
  urunStok = int.parse(stdin.readLineSync()!);

  urunAdlari.add(urunAdi);
  urunFiyatlari.add(urunFiyat);
  urunStoklari.add(urunStok);
  urunKatogorileri.add(urunKatogori);

  print(" ");
  print("Ürün Başarıyla Eklendi");
  print(
    "Ürün Adı: $urunAdi, Ürün Fiyatı: $urunFiyat, Ürün Katogorisi: $urunKatogori, Ürün Stok Sayısı: $urunStok",
  );
  print("         ");
}
