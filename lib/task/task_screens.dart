import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Digunakan untuk filter input

// --- HOME PAGE (Container Menu Tugas) ---

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Menu Tugas")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          MenuCard(
            title: "Piramida",
            icon: Icons.account_balance,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PiramidaPage()),
            ),
          ),
          MenuCard(
            title: "Konversi Waktu",
            icon: Icons.access_time,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const KonversiWaktuPage()),
            ),
          ),
          MenuCard(
            title: "Cek Hari",
            icon: Icons.calendar_today,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CekHariPage()),
            ),
          ),
        ],
      ),
    );
  }
}

// Widget Pembantu untuk Menu
class MenuCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const MenuCard({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, size: 40, color: Colors.blue.shade700),
        title: Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }
}

// --- PIRAMIDA PAGE ---

class PiramidaPage extends StatefulWidget {
  const PiramidaPage({super.key});

  @override
  _PiramidaPageState createState() => _PiramidaPageState();
}

class _PiramidaPageState extends State<PiramidaPage> {
  final TextEditingController _sisiController = TextEditingController();
  final TextEditingController _tinggiController = TextEditingController();
  double _volume = 0.0;
  double _kelilingAlas = 0.0; // Diubah nama variabel agar lebih jelas

  void hitung() {
    // Parsing input
    double sisi = double.tryParse(_sisiController.text) ?? 0.0;
    double tinggi = double.tryParse(_tinggiController.text) ?? 0.0;

    // Pastikan nilai tidak negatif
    if (sisi < 0 || tinggi < 0) {
      sisi = 0.0;
      tinggi = 0.0;
    }

    setState(() {
      // Volume Piramida Alas Persegi: V = 1/3 * sisi² * tinggi
      _volume = (1 / 3) * sisi * sisi * tinggi;
      // Keliling Alas Persegi: K = 4 * sisi
      _kelilingAlas = 4 * sisi;
    });
  }

  // Fungsi dart:math.sqrt dihapus karena tidak digunakan untuk Keliling Alas.

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Piramida (Volume & Keliling Alas)")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _sisiController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: "Masukkan Sisi Alas (cm)",
              ),
              // onChanged dihapus
            ),
            TextField(
              controller: _tinggiController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: "Masukkan Tinggi Piramida (cm)",
              ),
              // onChanged dihapus
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: hitung, // Hitung hanya dipanggil saat tombol diklik
              child: const Text("Hitung"), // Ganti teks kembali ke "Hitung"
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 30),
            Text(
              "Volume: ${_volume.toStringAsFixed(2)} cm³",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              "Keliling Alas: ${_kelilingAlas.toStringAsFixed(2)} cm",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

// --- KONVERSI WAKTU PAGE (DENGAN INPUT JAM DAN MENIT) ---

class KonversiWaktuPage extends StatefulWidget {
  const KonversiWaktuPage({super.key});

  @override
  _KonversiWaktuPageState createState() => _KonversiWaktuPageState();
}

class _KonversiWaktuPageState extends State<KonversiWaktuPage> {
  final TextEditingController _jamController = TextEditingController();
  final TextEditingController _menitController = TextEditingController();
  String _waktu = '---';

  void konversi() {
    int jam = int.tryParse(_jamController.text) ?? -1;
    int menit = int.tryParse(_menitController.text) ?? -1;

    if (jam < 0 || jam > 23 || menit < 0 || menit > 59) {
      setState(() {
        _waktu = "Input jam (0-23) atau menit (0-59) tidak valid.";
      });
      return;
    }

    // Asumsi input adalah WIB (GMT+7)
    String wibStr = _formatTime(jam, menit);

    // WITA = WIB + 1 jam (GMT+8)
    int witaJam = (jam + 1) % 24;
    String witaStr = _formatTime(witaJam, menit);

    // WIT = WIB + 2 jam (GMT+9)
    int witJam = (jam + 2) % 24;
    String witStr = _formatTime(witJam, menit);

    setState(() {
      _waktu = "WIB: $wibStr\nWITA: $witaStr\nWIT: $witStr";
    });
  }

  // Helper untuk memformat jam dan menit menjadi string HH:mm
  String _formatTime(int hour, int minute) {
    return '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
  }

  // Widget pembantu untuk input jam/menit
  Widget _buildTimeInput({
    required TextEditingController controller,
    required String label,
  }) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(2),
      ],
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        hintText: label.contains("Jam") ? "00-23" : "00-59",
      ),
      // onChanged dihapus di sini
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Konversi Waktu (Jam & Menit)")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: _buildTimeInput(
                    controller: _jamController,
                    label: "Jam",
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildTimeInput(
                    controller: _menitController,
                    label: "Menit",
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed:
                  konversi, // Konversi hanya dipanggil saat tombol diklik
              child: const Text("Konversi"),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Tampilan hasil yang lebih informatif
            Text(
              "Hasil Konversi:",
              style: TextStyle(
                fontSize: 16,
                color: Colors.blue.shade800,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Text(
                _waktu,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- CEK HARI PAGE ---

class CekHariPage extends StatefulWidget {
  const CekHariPage({super.key});

  @override
  _CekHariPageState createState() => _CekHariPageState();
}

class _CekHariPageState extends State<CekHariPage> {
  final TextEditingController _nomorController = TextEditingController();
  String _hari = '---';

  void cekHari() {
    int nomor = int.tryParse(_nomorController.text) ?? 0;
    String result;

    switch (nomor) {
      case 1:
        result = "Senin";
        break;
      case 2:
        result = "Selasa";
        break;
      case 3:
        result = "Rabu";
        break;
      case 4:
        result = "Kamis";
        break;
      case 5:
        result = "Jumat";
        break;
      case 6:
        result = "Sabtu";
        break;
      case 7:
        result = "Minggu";
        break;
      default:
        result = "Nomor tidak valid (Harus 1-7)";
        break;
    }

    setState(() {
      _hari = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cek Hari")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _nomorController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Masukkan nomor hari (1-7)",
              ),
              // onChanged dihapus
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(1),
              ],
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: cekHari, // Cek hanya dipanggil saat tombol diklik
              child: const Text("Cek"),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              "Hari: $_hari",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
