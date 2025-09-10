import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Praktikum Row & Column"),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  KotakWarna(
                    warna: Colors.blue,
                    teks: "",
                  ),
                  SizedBox(width: 20),
                  KotakWarna(
                    warna: Colors.green,
                    teks: "",
                  ),
                ],
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  KotakWarna(
                    warna: Colors.orange,
                    teks: "",
                  ),
                  SizedBox(width: 20),
                  KotakWarna(
                    warna: Colors.purple,
                    teks: "",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Widget kustom kotak dengan icon + text
class KotakWarna extends StatelessWidget {
  final Color warna;
  final String teks;

  KotakWarna({required this.warna, required this.teks});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: warna,
            border: Border.all(color: Colors.black, width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            Icons.thumb_up,
            color: Colors.red,
            size: 40,
          ),
        ),
        SizedBox(height: 8),
        Text(teks,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
