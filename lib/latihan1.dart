import 'package:flutter/material.dart';
import 'package:prak9/models/hewan.dart';

class Latihan1Widget extends StatelessWidget {
  const Latihan1Widget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final kucingList = [
      Kucing(nama: 'Mimi', beratKg: 2.5, warnaBulu: 'Putih'),
      Kucing(nama: 'Oren', beratKg: 3.0, warnaBulu: 'Oranye'),
      Kucing(nama: 'Luna', beratKg: 2.8, warnaBulu: 'Hitam'),
    ];

    final messages = <String>[];
    for (final k in kucingList) {
      final porsi = 150.0; // gram
      k.makan(porsi);
      messages.add('Kucing ${k.nama} sedang makan sebanyak ${porsi.toStringAsFixed(0)} gram. Sekarang berat ${k.beratKg.toStringAsFixed(2)} kg (${k.warnaBulu})');
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Latihan 1', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('memberikan makan pada beberapa kucing.'),
        const SizedBox(height: 8),
        ...messages.map((m) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Text(m),
            )),
      ],
    );
  }
}
