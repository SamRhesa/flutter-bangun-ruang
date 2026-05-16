import 'package:flutter/material.dart';

class Tabung extends StatefulWidget {
  const Tabung({super.key});

  @override
  State<Tabung> createState() => _TabungState();
}

class _TabungState extends State<Tabung> {
  TextEditingController jari = TextEditingController();
  TextEditingController tnggi = TextEditingController();

  String hasilLuas = 'belum ada hasil';
  String hasilVolume = 'belum ada hasil';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tabung'),
        backgroundColor: Colors.red[800],
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text(
              'Dengan aplikasi ini, kamu dapat menghitung volume, dan luas dari sebuah tabung, dengan hanya memasukkan Jari-jari, dan tingginya saja!',
            ),
            TextField(
              controller: jari,
              decoration: InputDecoration(label: Text('Jari-jari (cm)')),
            ),
            SizedBox(height: 10),
            TextField(
              controller: tnggi,
              decoration: InputDecoration(label: Text('Tinggi (cm)')),
            ),
            SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  double r = double.parse(jari.text);
                  double t = double.parse(tnggi.text);
                  double volume = 3.14 * r * r * t;
                  double luas = 2 * 3.14 * r * (r + t);

                  setState(() {
                    hasilLuas = '${luas.toStringAsFixed(2)}cm²';
                    hasilVolume = '${volume.toStringAsFixed(2)}cm²';
                  });
                },
                child: Text('Hitung!'),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [Text('Hasil:')],
            ),
            SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.all(8.0),
                  width: 170,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [Text('Luas Tabung:'), Text(hasilLuas)],
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(8.0),
                  width: 170,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [Text('Volume Tabung:'), Text(hasilVolume)],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
