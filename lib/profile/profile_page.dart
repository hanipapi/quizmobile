import 'package:flutter/material.dart';

// Profile Page
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile Diri"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Card(
            // <--- SATU CARD
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            margin: const EdgeInsets.all(8),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // --- FOTO ---
            
                  CircleAvatar(
                    radius: 75, 
                    backgroundImage: const AssetImage('assets/user_photo.jpg'),
                    backgroundColor: Colors.blue.shade100,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Informasi Data Diri",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  const Divider(
                    height: 30,
                    thickness: 1.5,
                    color: Colors.blueGrey,
                  ),

                  // --- DATA DIRI DALAM SATU CARD ---
                  const InfoRow(title: "Nama", value: "Hanif Afifudin"),
                  const InfoRow(title: "NIM", value: "124230009"),
                  const InfoRow(
                    title: "Tempat, Tgl Lahir",
                    value: "Jogja, 03-Mei-2004",
                  ),
                  const InfoRow(title: "Hobi", value: "Fotografi, Desain"),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Widget Pembantu untuk Baris Informasi
class InfoRow extends StatelessWidget {
  final String title;
  final String value;

  const InfoRow({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140, 
            child: Text(
              "$title:",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 16, color: Colors.black54),
            ),
          ),
        ],
      ),
    );
  }
}
