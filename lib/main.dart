import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wisata',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const DetailScreen(),
    );
  }
}

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Gambar
              Image.network(
                'https://picsum.photos/800/400',
                width: double.infinity,
                height: 220,
                fit: BoxFit.cover,
              ),
              // Nama tempat
              Container(
                margin: const EdgeInsets.symmetric(vertical: 16),
                child: const Center(
                  child: Text(
                    'Farm House Lembang',
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              // Info singkat
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      children: [
                        Icon(Icons.calendar_today),
                        SizedBox(height: 8),
                        Text('Open Everyday'),
                      ],
                    ),
                    Column(
                      children: [
                        Icon(Icons.access_time),
                        SizedBox(height: 8),
                        Text('09:00 - 20:00'),
                      ],
                    ),
                    Column(
                      children: [
                        Icon(Icons.monetization_on),
                        SizedBox(height: 8),
                        Text('Rp 25.000'),
                      ],
                    ),
                  ],
                ),
              ),
              // Deskripsi
              Container(
                padding: const EdgeInsets.all(16),
                child: const Text(
                  'Berada di jalur utama Bandung-Lembang, Farm House menyajikan '
                  'suasana ala Eropa dengan spot foto, kebun, dan berbagai wahana '
                  'yang cocok untuk liburan keluarga.',
                  textAlign: TextAlign.justify,
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}