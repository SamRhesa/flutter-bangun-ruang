import 'package:flutter/material.dart';

class Kubus extends StatefulWidget {
  const Kubus({super.key});

  @override
  State<Kubus> createState() => _KubusState();
}


class _KubusState extends State<Kubus> {
  
  TextEditingController pnjng = TextEditingController();
  String hasilLuas = 'belum ada hasil';
  String hasilVolume = 'belum ada hasil';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Kubus'),
        backgroundColor: Colors.red[800],
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text(
              'Dengan aplikasi ini, kamu dapat menghitung volume, dan luas permukaan sebuah kubus, dengan hanya memasukkan panjang sisinya saja!',
            ),
            TextField(
              controller: pnjng,
              decoration: InputDecoration(label: Text('Panjang Sisi (cm)')),
            ),
            SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: () {
                double p = double.parse(pnjng.text);
                double luas = 6 * p * p;
                double volume = p * p * p;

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
                      Text('Luas Kubus:'),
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
                      Text('Volume Kubus:'),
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
