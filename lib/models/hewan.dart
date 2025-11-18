import 'package:flutter/foundation.dart';

/// Model classes: Hewan and Kucing
class Hewan {
  String nama;
  double beratKg;

  Hewan({required this.nama, required this.beratKg});

  /// tambah berat berdasarkan porsi dalam gram
  void makan(double porsiGram) {
    beratKg += porsiGram / 1000.0;
  }
}

class Kucing extends Hewan {
  String warnaBulu;

  Kucing({required String nama, required double beratKg, required this.warnaBulu})
      : super(nama: nama, beratKg: beratKg);

  @override
  void makan(double porsiGram) {
    super.makan(porsiGram);
    // tampilkan pesan sesuai permintaan latihan 1
    debugPrint('Kucing $nama sedang makan sebanyak ${porsiGram.toStringAsFixed(0)} gram.');
  }
}
