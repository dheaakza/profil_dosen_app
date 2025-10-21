import 'package:flutter/material.dart';

void main() {
  runApp(const ProfilDosenApp());
}

class ProfilDosenApp extends StatelessWidget {
  const ProfilDosenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profil Dosen App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      home: const DaftarDosenPage(),
    );
  }
}

// ===================== HALAMAN 1: DAFTAR DOSEN ===================== //
class DaftarDosenPage extends StatelessWidget {
  const DaftarDosenPage({super.key});

  // Data dosen contoh
  final List<Map<String, dynamic>> daftarDosen = const [
    {
      'nama': 'Dr. Ahmad Nasukha, S.Hum., M.S.I.',
      'jabatan': 'Dosen Pemrograman Mobile',
      'gender': 'pria',
      'email': 'ahmad.nasukha@uinjambi.ac.id',
      'telepon': '081234567890',
      'deskripsi':
      'Ahmad Nasukha adalah dosen berpengalaman dalam bidang pemrograman mobile dan membuat aplikasi.'
    },
    {
      'nama': 'Dila Nurlaila, M.Kom.',
      'jabatan': 'Dosen Rekayasa Perangkat Lunak',
      'gender': 'wanita',
      'email': 'dilanuilaila@uinjambi.ac.id',
      'telepon': '082233445566',
      'deskripsi':
      'Dila Nurlaila aktif dalam penelitian mengenai AI dan berpengalaman dalam bidang rekayasa perangkat lunak.'
    },
    {
      'nama': 'Hery Afriyadi, SE., S.Kom., M.Si.',
      'jabatan': 'Dosen Metodologi Penelitian',
      'gender': 'pria',
      'email': 'hery.afriyadi@uinjambi.ac.id',
      'telepon': '087712345678',
      'deskripsi':
      'Hery Afriyadi berfokus pada pengembangan dan penyelesaian tugas akhir yaitu skripsi .'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Dosen'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.blue[50],
      body: ListView.builder(
        padding: const EdgeInsets.all(12.0),
        itemCount: daftarDosen.length,
        itemBuilder: (context, index) {
          final dosen = daftarDosen[index];
          final isPria = dosen['gender'] == 'pria';

          return Card(
            color: Colors.white,
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: CircleAvatar(
                radius: 28,
                backgroundColor: isPria ? Colors.blueAccent : Colors.pinkAccent,
                child: Icon(
                  isPria ? Icons.man_rounded : Icons.woman_rounded,
                  color: Colors.white,
                  size: 30,
                ),
              ),
              title: Text(
                dosen['nama'],
                style:
                const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: Text(dosen['jabatan']),
              trailing: const Icon(Icons.arrow_forward_ios_rounded,
                  color: Colors.grey),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailDosenPage(dosen: dosen),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// ===================== HALAMAN 2: DETAIL DOSEN ===================== //
class DetailDosenPage extends StatelessWidget {
  final Map<String, dynamic> dosen;

  const DetailDosenPage({super.key, required this.dosen});

  @override
  Widget build(BuildContext context) {
    final isPria = dosen['gender'] == 'pria';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Dosen'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF64B5F6), Color(0xFF1976D2)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor:
                      isPria ? Colors.blueAccent : Colors.pinkAccent,
                      child: Icon(
                        isPria ? Icons.man_rounded : Icons.woman_rounded,
                        color: Colors.white,
                        size: 60,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      dosen['nama'],
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      dosen['jabatan'],
                      style: const TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                    const Divider(height: 30, thickness: 1.2),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const Icon(Icons.email, color: Colors.blueAccent),
                        const SizedBox(width: 8),
                        Text(dosen['email']),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const Icon(Icons.phone, color: Colors.green),
                        const SizedBox(width: 8),
                        Text(dosen['telepon']),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Text(
                      dosen['deskripsi'],
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 15, color: Colors.black87),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Kembali'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
