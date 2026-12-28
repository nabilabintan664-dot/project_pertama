class Mahasiswa {
  final String nim;
  final String nama;
  String? catatan; // boleh null

  Mahasiswa({required this.nim, required this.nama, this.catatan});

  void perkenalan() {
    print('Saya $nama ($nim)');
    print('Catatan: ${catatan ?? 'Tidak ada catatan'}');
    print('Panjang catatan: ${catatan?.length ?? 0}');
  }
}

void main() {
  final mhs = Mahasiswa(nim: '241080200111', nama: 'Bintan Nabilah Faradisa');
  mhs.perkenalan(); // catatan masih null

  mhs.catatan = 'Sedang belajar Dart dan Flutter';
  mhs.perkenalan(); // catatan sudah terisi
}
