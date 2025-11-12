class Absen {
  final DateTime waktu;
  final String status;
  final String lokasi;

  Absen({
    required this.waktu,
    required this.status,
    required this.lokasi,
  });
}

// Riwayat absensi global
List<Absen> riwayatAbsensi = [];
