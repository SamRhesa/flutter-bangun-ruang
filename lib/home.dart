import 'package:flutter/material.dart';
import 'package:hitung_bangun_ruang/balok.dart';
import 'package:hitung_bangun_ruang/kubus.dart';
import 'package:hitung_bangun_ruang/prisma.dart';
import 'package:hitung_bangun_ruang/tabung.dart';

class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

TextEditingController user = TextEditingController();

class _HalamanUtamaState extends State<HalamanUtama> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Kalkulator Bangun Ruang'),
        backgroundColor: Colors.red[800],
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Selamat datang di kalkulator bangun ruang!',style: TextStyle(
                fontSize: 17
              ),),
              SizedBox(
                height: 20,
              ),
              Text('Silahkan pilih salah satu bangun ruang dibawah ini!'),
              SizedBox(height: 10,),
              Row(
                children: [
                  IconButton(onPressed: (){
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => Kubus()));
                  }, icon: Icon(Icons.square)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Kubus', style: TextStyle(
                        fontSize: 17
                      ),),
                      Text('Hitung volume dan luas permukaan dengan \nmudah')
                    ],
                  )
                ],
              ),
              SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  IconButton(onPressed: (){
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => Balok()));
                  }, icon: Icon(Icons.category)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Balok', style: TextStyle(
                        fontSize: 17,
                      ),),
                      Text('Cari volume dan luas permukaan dari panjang,\nlebar, dan tinggi')
                    ],
                  )
                ],
              ),
              SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  IconButton(onPressed: (){
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => Tabung()));
                  }, icon: Icon(Icons.circle)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Tabung', style: TextStyle(
                        fontSize: 17
                      ),),
                      Text('Hitung kapasitas dan luas permukaan tabung \nsecara praktis')
                    ],
                  )
                ],
              ),
              SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  IconButton(onPressed: (){
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => Prisma()));
                  }, icon: Icon(Icons.change_history)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Prisma Segitiga', style: TextStyle(
                        fontSize: 17
                      ),),
                      Text('Hitung volume dan luas permukaan prisma \nsegitiga')
                    ],
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
