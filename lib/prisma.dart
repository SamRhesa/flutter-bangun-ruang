import 'package:flutter/material.dart';

class Prisma extends StatefulWidget {
  const Prisma({super.key});

  @override
  State<Prisma> createState() => _PrismaState();
}

class _PrismaState extends State<Prisma> {
  TextEditingController alas = TextEditingController();
  TextEditingController tinggiSegitiga = TextEditingController();
  TextEditingController sisi1 = TextEditingController();
  TextEditingController sisi2 = TextEditingController();
  TextEditingController tinggiPrisma = TextEditingController();

  String hasilLuas = 'belum ada hasil';
  String hasilVolume = 'belum ada hasil';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Prisma Segitiga'),
        backgroundColor: Colors.red[800],
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text(
              'Dengan aplikasi ini, kamu dapat menghitung volume, dan luas dari sebuah prisma segitiga!',
            ),
            TextField(
              controller: alas,
              decoration: InputDecoration(label: Text('alas (cm)')),
            ),
            SizedBox(height: 10),
            TextField(
              controller: tinggiSegitiga,
              decoration: InputDecoration(label: Text('Tinggi Segitiga (cm)')),
            ),
            SizedBox(height: 10),
            TextField(
              controller: sisi1,
              decoration: InputDecoration(label: Text('Sisi Miring 1 (cm)')),
            ),
            SizedBox(height: 10),
            TextField(
              controller: sisi2,
              decoration: InputDecoration(label: Text('Sisi Miring 2 (cm)')),
            ),
            SizedBox(height: 10),
            TextField(
              controller: tinggiPrisma,
              decoration: InputDecoration(label: Text('Tinggi Prisma (cm)')),
            ),
            SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  double a = double.parse(alas.text);
                  double ts = double.parse(tinggiSegitiga.text);
                  double s1 = double.parse(sisi1.text);
                  double s2 = double.parse(sisi2.text);
                  double tp = double.parse(tinggiPrisma.text);

                  double luasAlas = 0.5 * a * ts;
                  double volume = luasAlas * tp;
                  double keliling = a + s1 + s2;
                  double luas = (2 * luasAlas) + (keliling * tp);

                  setState(() {
                    hasilLuas = '${luas}cm²';
                    hasilVolume = '${volume}cm²';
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
                    children: [Text('Luas Prisma:'), Text(hasilLuas)],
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
                    children: [Text('Volume Prisma:'), Text(hasilVolume)],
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
