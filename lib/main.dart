import 'package:flutter/material.dart';

void main() {
  runApp(SambaboApp());
}

class SambaboApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Explore Sambabo',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: HalamanUtama(),
    );
  }
}

class HalamanUtama extends StatefulWidget {
  @override
  _HalamanUtamaState createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  int _index = 0;
  int jumlahOrang = 2;
  int hargaTiket = 5000;
  List<String> riwayatPesan = [];
  String tanggalDipilih = "Pilih Tanggal";

  int totalHarga() => jumlahOrang * hargaTiket;

  void pesanTiket() {
    setState(() {
      riwayatPesan.add("$jumlahOrang orang - Rp ${totalHarga()} - $tanggalDipilih");
      _index = 3;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Tiket berhasil dipesan!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> halaman = [
      // 1. BERANDA
      SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Selamat Datang di", style: TextStyle(fontSize: 16, color: Colors.grey)),
            Text("Air Terjun\nSambabo 💦", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.teal)),
            SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset("assets/terjun (1).jpeg", height: 220, width: double.infinity, fit: BoxFit.cover),
            ),
            SizedBox(height: 8),
            Text("Gerbang Desa Wisata - Ulumambi Barat", style: TextStyle(color: Colors.grey, fontSize: 13)),
            SizedBox(height: 16),
            Text("Surga tersembunyi di Desa Wisata Ulumambi Barat. Airnya jernih, udaranya sejuk, dan pemandangan hutannya masih alami."),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _infoKecil(Icons.confirmation_num, "Rp 5rb", "Tiket"),
                _infoKecil(Icons.access_time, "08.00 - 17.00", "Buka"),
                _infoKecil(Icons.location_on, "± 50 mnt", "Dari Kota"),
              ],
            ),
            SizedBox(height: 20),
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset("assets/terjun (7).jpeg", height: 200, width: double.infinity, fit: BoxFit.cover),
            ),
          ],
        ),
      ),
      // 2. GALERI
      ListView(
        padding: EdgeInsets.all(12),
        children: [
          _kartuSpotFoto("Gerbang Wisata", "Selamat Datang di Objek Wisata Air Terjun Sambabo, Desa Wisata Ulumambi Barat.", "assets/terjun (1).jpeg"),
          _kartuSpotFoto("Air Terjun Utama", "Spot utama, airnya paling deras dan jernih.", "assets/terjun (2).jpeg"),
          _kartuSpotFoto("Jalur Trekking", "Jalan setapak 20 menit, pemandangan sungai dan hutan.", "assets/terjun (3).jpeg"),
          _kartuSpotFoto("Air Terjun dari Dekat", "Dari dekat kelihatan megah banget.", "assets/terjun (5).jpeg"),
          _kartuSpotFoto("Air Terjun dari Hutan", "Dikelilingi pohon rindang, udaranya sejuk.", "assets/terjun (6).jpeg"),
          _kartuSpotFoto("Jembatan Bambu", "Jembatan bambu di atas sungai, spot paling seru!", "assets/terjun (7).jpeg"),
        ],
      ),
      // 3. TIKET
      Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Pesan Tiket", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text("Harga per orang: Rp $hargaTiket"),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Tanggal Kunjungan:", style: TextStyle(fontSize: 16)),
                ElevatedButton(
                  onPressed: () async {
                    DateTime? picked = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime.now(), lastDate: DateTime(2027));
                    if (picked != null) setState(() => tanggalDipilih = "${picked.day}/${picked.month}/${picked.year}");
                  },
                  child: Text(tanggalDipilih),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Jumlah Orang: $jumlahOrang", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Row(
                  children: [
                    IconButton(icon: Icon(Icons.remove_circle), onPressed: () { if (jumlahOrang > 1) setState(() => jumlahOrang--); }),
                    IconButton(icon: Icon(Icons.add_circle), onPressed: () => setState(() => jumlahOrang++)),
                  ],
                ),
              ],
            ),
            SizedBox(height: 20),
            Container(
              padding: EdgeInsets.all(16),
              width: double.infinity,
              decoration: BoxDecoration(color: Colors.teal[50], borderRadius: BorderRadius.circular(12)),
              child: Text("Total Bayar: Rp ${totalHarga()}", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal)),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: pesanTiket,
              style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 50)),
              child: Text("PESAN SEKARANG"),
            ),
          ],
        ),
      ),
      // 4. INFO
      Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Info & Rute", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text("📍 Rute: Naik motor ± 30 menit dari kota, lanjut jalan kaki 20 menit."),
            Text("🅿️ Fasilitas: Parkir, Warung, Gazebo"),
            Text("⚠️ Tips: Pakai sendal gunung, bawa baju ganti, jangan berenang saat hujan."),
            SizedBox(height: 20),
            Text("Riwayat Pesananmu:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Expanded(
              child: riwayatPesan.isEmpty
                  ? Center(child: Text("Belum ada pesanan"))
                  : ListView.builder(
                      itemCount: riwayatPesan.length,
                      itemBuilder: (context, i) => Card(child: ListTile(leading: Icon(Icons.confirmation_num), title: Text(riwayatPesan[i]))),
                    ),
            ),
          ],
        ),
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: Text("Explore Sambabo")),
      body: halaman[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.teal,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Beranda"),
          BottomNavigationBarItem(icon: Icon(Icons.photo), label: "Galeri"),
          BottomNavigationBarItem(icon: Icon(Icons.confirmation_num), label: "Tiket"),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: "Info"),
        ],
      ),
    );
  }

  Widget _infoKecil(IconData icon, String judul, String sub) {
    return Column(children: [Icon(icon, color: Colors.teal, size: 30), SizedBox(height: 4), Text(judul, style: TextStyle(fontWeight: FontWeight.bold)), Text(sub, style: TextStyle(color: Colors.grey))]);
  }

  Widget _kartuSpotFoto(String nama, String desc, String fotoPath) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(fotoPath, width: 100, height: 100, fit: BoxFit.cover),
          ),
          SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(nama, style: TextStyle(fontWeight: FontWeight.bold)), SizedBox(height: 4), Text(desc)])),
        ],
      ),
    );
  }
}