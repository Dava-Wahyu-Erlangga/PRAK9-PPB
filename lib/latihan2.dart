import 'package:flutter/material.dart';
import 'package:prak9/models/hewan.dart';

class Latihan2Widget extends StatefulWidget {
  const Latihan2Widget({Key? key}) : super(key: key);

  @override
  State<Latihan2Widget> createState() => _Latihan2WidgetState();
}

class _Latihan2WidgetState extends State<Latihan2Widget> {
  late Hewan hewan;

  @override
  void initState() {
    super.initState();
    hewan = Hewan(nama: 'mulyono', beratKg: 5.0);
  }

  void _makan() {
    setState(() {
      hewan.makan(1000.0); // tambah 1 kg
    });
  }

  void _lari() {
    setState(() {
      hewan.beratKg = (hewan.beratKg - 0.5).clamp(0.0, double.infinity);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Latihan 2', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Tombol Makan menambah 1 kg, Lari mengurangi 0.5 kg.'),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Nama: ${hewan.nama}', style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 6),
                Text('Berat: ${hewan.beratKg.toStringAsFixed(2)} kg', style: const TextStyle(fontSize: 16)),
              ],
            ),
            Row(
              children: [
                ElevatedButton(
                  onPressed: _makan,
                  child: const Text('Makan (+1 kg)'),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _lari,
                  child: const Text('Lari (-0.5 kg)'),
                ),
              ],
            )
          ],
        ),
      ],
    );
  }
}
