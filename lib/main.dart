import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true, 
        colorSchemeSeed: Colors.green,
      ),
      home: const MainPage(),
    );
  }
}

// --- HALAMAN UTAMA DENGAN NAVIGASI ---
class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 1; // Default ke tab "Tugas"

  // Navigasi halaman
  final List<Widget> _pages = [
    const Center(child: Text("Halaman Forum (Stream)", style: TextStyle(fontSize: 18))),
    const ClassworkPage(),
    const PeoplePage(), // Halaman Anggota dengan nama teman-temanmu
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: Colors.green[800],
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: "Forum"),
          BottomNavigationBarItem(icon: Icon(Icons.assignment_outlined), label: "Tugas"),
          BottomNavigationBarItem(icon: Icon(Icons.people_outline), label: "Anggota"),
        ],
      ),
    );
  }
}

// --- HALAMAN TUGAS ---
class ClassworkPage extends StatelessWidget {
  const ClassworkPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Google Classroom"), centerTitle: true),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return Column(
            children: [
              if (index == 0) _buildBanner(), 
              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Colors.green,
                  child: Icon(Icons.assignment, color: Colors.white, size: 20),
                ),
                title: Text("Tugas Praktikum Ke-${index + 1}"),
                subtitle: Text("Tenggat: Besok, 23:59"),
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(
                    builder: (context) => DetailTugasPage(judul: "Tugas Praktikum ${index + 1}"),
                  ));
                },
              ),
              const Divider(indent: 70, endIndent: 20),
            ],
          );
        },
      ),
    );
  }

  Widget _buildBanner() {
    return Container(
      margin: const EdgeInsets.all(16),
      height: 120,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.green,
        borderRadius: BorderRadius.circular(10),
        image: const DecorationImage(
          image: NetworkImage('https://www.gstatic.com/classroom/themes/Honors.jpg'),
          fit: BoxFit.cover,
        ),
      ),
      child: const Padding(
        padding: EdgeInsets.all(16),
        child: Text("Praktikum Mobile - IF 1", 
          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
      ),
    );
  }
}

// --- HALAMAN ANGGOTA (DENGAN NAMA BAHRAN, RIDHO, WIBI) ---
class PeoplePage extends StatelessWidget {
  const PeoplePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Daftar nama teman-temanmu
    final List<String> teman = ["Bahran Si", "Ridho Si", "Wibi Si"];

    return Scaffold(
      appBar: AppBar(title: const Text("Anggota Kelas")),
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 20, 16, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Pengajar", style: TextStyle(fontSize: 28, color: Colors.green, fontWeight: FontWeight.w400)),
                Divider(color: Colors.green, thickness: 1),
              ],
            ),
          ),
          const ListTile(
            leading: CircleAvatar(backgroundColor: Colors.blue, child: Icon(Icons.person, color: Colors.white)),
            title: Text("Dosen Pengampu", style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 20),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 20, 16, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Teman Sekelas", style: TextStyle(fontSize: 28, color: Colors.green, fontWeight: FontWeight.w400)),
                Divider(color: Colors.green, thickness: 1),
              ],
            ),
          ),
          // Loop untuk menampilkan nama Bahran, Ridho, dan Wibi
          ...teman.map((nama) => ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.grey[300],
              child: Text(nama[0], style: const TextStyle(color: Colors.black)),
            ),
            title: Text(nama),
            onTap: () {}, // Bisa dipencet tapi tidak ke mana-mana
          )).toList(),
        ],
      ),
    );
  }
}

// --- HALAMAN DETAIL ---
class DetailTugasPage extends StatelessWidget {
  final String judul;
  const DetailTugasPage({super.key, required this.judul});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Tugas")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(judul, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green)),
            const Divider(height: 40),
            const Text("Instruksi:", style: TextStyle(fontWeight: FontWeight.bold)),
            const Text("Kerjakan praktikum layouting ini dengan jujur dan teliti."),
          ],
        ),
      ),
    );
  }
}