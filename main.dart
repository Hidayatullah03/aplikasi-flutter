import 'package:flutter/material.dart';

void main() {
  runApp(DoaKuApp());
}

class DoaKuApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DoaKu',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      debugShowCheckedModeBanner: false,
      home: BottomNavBar(),
    );
  }
}

// =====================================================
// 🔽 Halaman Utama dengan Navbar
// =====================================================
class BottomNavBar extends StatefulWidget {
  @override
  _BottomNavBarState createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _selectedIndex = 0;

  // Daftar halaman
  final List<Widget> _pages = [
    HomePage(),
    DetailPage(),
    AboutPage(),
  ];

  // Saat tab ditekan
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("DoaKu – Doa Harian Muslim"),
        centerTitle: true,
      ),
      body: _pages[_selectedIndex],

      // 🔽 Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: "Doa",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info_outline),
            label: "About",
          ),
        ],
      ),
    );
  }
}

// =====================================================
// 🏠 Halaman 1: HomePage
// =====================================================
class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.mosque, size: 80, color: Colors.green),
            SizedBox(height: 20),
            Text(
              "Selamat Datang di DoaKu",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              "Aplikasi yang berisi kumpulan doa-doa harian untuk umat Muslim.",
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// 📖 Halaman 2: DetailPage (Daftar Doa)
// =====================================================
class DetailPage extends StatelessWidget {
  final List<Map<String, String>> doaList = [
    {
      "judul": "Doa Sebelum Makan",
      "arabic":
          "اللَّهُمَّ بَارِكْ لَنَا فِيمَا رَزَقْتَنَا وَقِنَا عَذَابَ النَّارِ",
      "arti":
          "Ya Allah, berkahilah kami pada rezeki yang telah Engkau berikan dan lindungilah kami dari azab api neraka.",
    },
    {
      "judul": "Doa Sesudah Makan",
      "arabic":
          "الْـحَمْدُ للهِ الَّذِي أَطْعَمَنَا وَسَقَانَا وَجَعَلَنَا مِنَ الْمُسْلِمِينَ",
      "arti":
          "Segala puji bagi Allah yang telah memberi kami makan dan minum serta menjadikan kami termasuk orang-orang Islam.",
    },
    {
      "judul": "Doa Sebelum Tidur",
      "arabic": "بِاسْمِكَ اللّهُمَّ أَحْيَا وَبِاسْمِكَ أَمُوتُ",
      "arti": "Dengan nama-Mu ya Allah aku hidup dan dengan nama-Mu aku mati.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: doaList.length,
      itemBuilder: (context, index) {
        final doa = doaList[index];
        return Card(
          margin: EdgeInsets.all(10),
          elevation: 3,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Text(
                  doa['judul']!,
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green[800]),
                ),
                SizedBox(height: 10),
                Text(
                  doa['arabic']!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontFamily: 'Amiri',
                    color: Colors.green[700],
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  doa['arti']!,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// =====================================================
// ℹ️ Halaman 3: AboutPage
// =====================================================
class AboutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.person, size: 80, color: Colors.green),
            SizedBox(height: 20),
            Text(
              "Tentang Aplikasi",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              "DoaKu adalah aplikasi sederhana berisi kumpulan doa harian untuk umat Muslim. "
              "Dibuat untuk membantu pengguna agar dapat membaca doa dengan mudah.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 25),
            Text(
              "Dibuat oleh: Nurul Hidayatullah",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green),
            ),
            SizedBox(height: 5),
            Text("Versi 1.0.0", style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}

