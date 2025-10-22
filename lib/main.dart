import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Macam-Macam Hewan',
      home: Scaffold(
        appBar: AppBar(
          title: Text('Macam-Macam Hewan'),
          backgroundColor: Colors.blueAccent,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Gambar di bagian atas
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
                  height: 180,
                  fit: BoxFit.cover,
                ),
              ),

              SizedBox(height: 20),

              // Teks judul dan deskripsi
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Burung Hantu',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Hewan malam yang memiliki penglihatan tajam dan dikenal bijaksana.',
                    style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                  ),
                ],
              ),

              SizedBox(height: 20),

              // Baris ikon dan tombol
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Icon(Icons.favorite, color: Colors.red, size: 32),
                      Text('Suka'),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.share, color: Colors.blue, size: 32),
                      Text('Bagikan'),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.comment, color: Colors.green, size: 32),
                      Text('Komentar'),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 25),

              // Tombol aksi
              ElevatedButton.icon(
                onPressed: () {
                  // Aksi tombol ketika ditekan
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Kamu menekan tombol Lihat Detail!'),
                    ),
                  );
                },
                icon: Icon(Icons.visibility),
                label: Text('Lihat Detail'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
