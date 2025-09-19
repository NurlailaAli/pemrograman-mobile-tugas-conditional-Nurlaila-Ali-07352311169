import 'dart:io';

void main() {
  //Meminta inputan pengguna
  stdout.write("Masukan nilai Anda: ");                                                    
  String? input = stdin.readLineSync();

  //Ubah str jadi int agar angka dapat dibandingkan
  if (input != null) {
    int? nilai = int.tryParse(input);                                                  

    //Validasi input (harus angka 0-100)
    if (nilai == null || nilai < 0 || nilai > 100) {                                   
      print("Inputan tidak valid. Harus berupa angka antara 0 - 100.");
    } else {
      // Deklarasi dan inisialisasi variabel grade kosong
      String grade = "";                                                             

      //Menentukan Grade berdasarkan nilai
      if (nilai >= 85) {                                                             
        grade = "A";
      } else if (nilai >= 70) {
        grade = "B";
      } else if (nilai >= 60) {
        grade = "C";
      } else if (nilai >= 50) {
        grade = "D";
      } else {
        grade = "E";
      }

      //Menampilkan hasil
      print("Skor Anda: $nilai");                                                    
      print("Grade Anda: $grade");
    }
  }
}