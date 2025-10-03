import 'package:flutter/material.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Poppins',
      ),
      home: const PortfolioPage(),
    );
  }
}

class PortfolioPage extends StatelessWidget {
  const PortfolioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // FOTO PROFIL
              Center(
                child: CircleAvatar(
                  radius: 70,
                  backgroundImage: AssetImage('assets/images/FotoRani.jpg'),
                ),
              ),
              const SizedBox(height: 15),

              // NAMA
              const Text(
                "Rani Indah Chintya Rahman",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              // JABATAN / ROLE
              const Text(
                "Flutter Developer | Mobile Engineer",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 20),
              const Divider(),

              // ABOUT ME
              buildSectionTitle("Tentang Saya"),
              const Text(
                "Saya seorang developer dengan pengalaman membuat aplikasi "
                "mobile menggunakan Flutter. Memiliki minat dalam UI/UX "
                "dan pengembangan aplikasi berbasis Android & iOS.",
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              // SKILLS
              buildSectionTitle("Keahlian"),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  buildSkillChip("Flutter"),
                  buildSkillChip("Dart"),
                  buildSkillChip("Firebase"),
                  buildSkillChip("REST API"),
                  buildSkillChip("UI/UX Design"),
                ],
              ),

              const SizedBox(height: 20),

              // PROJECTS
              buildSectionTitle("Proyek"),
              buildProjectCard(
                "Aplikasi Portfolio",
                "Aplikasi Flutter untuk menampilkan profil, "
                    "keahlian, dan proyek.",
              ),
              buildProjectCard(
                "E-Commerce App",
                "Aplikasi belanja online dengan integrasi API dan pembayaran.",
              ),

              const SizedBox(height: 20),

              // CONTACT
              buildSectionTitle("Kontak"),
              ListTile(
                leading: const Icon(Icons.email),
                title: const Text("emailanda@gmail.com"),
              ),
              ListTile(
                leading: const Icon(Icons.phone),
                title: const Text("+62 812-3456-7890"),
              ),
              ListTile(
                leading: const Icon(Icons.link),
                title: const Text("github.com/username"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget buildSkillChip(String skill) {
    return Chip(
      label: Text(skill),
      backgroundColor: Colors.blue.shade100,
    );
  }

  Widget buildProjectCard(String title, String desc) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(desc),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}
