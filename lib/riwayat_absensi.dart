import 'package:flutter/material.dart';
import 'models/model_absen.dart';

class RiwayatAbsensiPage extends StatefulWidget {
  const RiwayatAbsensiPage({super.key});

  @override
  State<RiwayatAbsensiPage> createState() => _RiwayatAbsensiPageState();
}

class _RiwayatAbsensiPageState extends State<RiwayatAbsensiPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Riwayat Absensi",
          style: TextStyle(color: Colors.white,),
        ),
        backgroundColor: const Color(0xFF005BBB),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 10),
        itemCount: riwayatAbsensi.length,
        itemBuilder: (context, index) {
          final absen = riwayatAbsensi[index];

          // Format tanggal & jam
          final hariList = ["Senin", "Selasa", "Rabu", "Kamis", "Jumat", "Sabtu", "Minggu"];
          final bulanList = ["Jan", "Feb", "Mar", "Apr", "Mei", "Jun", "Jul", "Agu", "Sep", "Okt", "Nov", "Des"];
          final tanggalStr = "${hariList[absen.waktu.weekday - 1]}, "
              "${absen.waktu.day} ${bulanList[absen.waktu.month - 1]} ${absen.waktu.year}";
          final jamStr = "${absen.waktu.hour.toString().padLeft(2,'0')}:"
              "${absen.waktu.minute.toString().padLeft(2,'0')}:"
              "${absen.waktu.second.toString().padLeft(2,'0')}";

          // Pilih ikon sesuai status
          IconData iconData;
          Color iconColor;
          if (absen.status == "Check In") {
            iconData = Icons.login; // ikon masuk
            iconColor = Colors.green;
          } else {
            iconData = Icons.logout; // ikon keluar
            iconColor = Colors.orange;
          }

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            color: Colors.blue[50],
            child: ListTile(
              leading: Icon(iconData, color: iconColor, size: 30),
              title: Text(
                absen.status,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(tanggalStr, style: const TextStyle(fontSize: 14)),
                  Text("Jam: $jamStr", style: const TextStyle(fontSize: 14)),
                  Text("Lokasi: ${absen.lokasi}", style: const TextStyle(fontSize: 14)),
                  const SizedBox(height: 4),
                ],
              ),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}
