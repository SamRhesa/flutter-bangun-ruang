import 'package:flutter/material.dart';

class Balok extends StatefulWidget {
  const Balok({super.key});

  @override
  State<Balok> createState() => _BalokState();
}

class _BalokState extends State<Balok> {

  TextEditingController pnjng = TextEditingController();
  TextEditingController lbr = TextEditingController();
  TextEditingController tnggi = TextEditingController();

  String hasilLuas = 'belum ada hasil';
  String hasilVolume = 'belum ada hasil';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Balok'),
        backgroundColor: Colors.red[800],
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text(
              'Dengan aplikasi ini, kamu dapat menghitung volume, dan luas permukaan sebuah balok, dengan hanya memasukkan panjang, luas, dan lebarnya saja!',
            ),
            TextField(
              controller: pnjng,
              decoration: InputDecoration(label: Text('Panjang (cm)')),
            ),
            SizedBox(height: 10),
            TextField(
              controller: lbr,
              decoration: InputDecoration(label: Text('Lebar (cm)')),
            ),
            SizedBox(height: 10),
            TextField(
              controller: tnggi,
              decoration: InputDecoration(label: Text('Tinggi (cm)')),
            ),
            SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: () {
                double p = double.parse(pnjng.text);
                double l = double.parse(lbr.text);
                double t = double.parse(tnggi.text);
                double luas = 2 * ((p * l) + (p * t) + (l * t));
                double volume = p * l * t;

                setState(() {
                  hasilLuas = '${luas}cm²';
                  hasilVolume = '${volume}cm²';
                });
              }, child: Text('Hitung!')),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text('Hasil:'),
              ],
            ),
            SizedBox(height: 5,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.all(8.0),
                  width: 170,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(10)
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Luas Balok:'),
                      Text(hasilLuas)
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(8.0),
                  width: 170,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(10)
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Volume Balok:'),
                      Text(hasilVolume)
                    ],
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}