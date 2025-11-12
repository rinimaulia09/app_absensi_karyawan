import 'package:flutter/material.dart';
import 'login_page.dart';
import 'absen_page.dart';
import 'riwayat_absensi.dart';
import 'models/model_absen.dart';
import 'notifikasi_page.dart';
import 'profil_page.dart';
import 'cuti_page.dart';
import 'informasi_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      const HomeBody(),
      const NotifikasiPageWrapper(),
      const ProfilPageWrapper(),
    ];
  }

  void _onItemTapped(int index) {
    if (index < 0 || index >= _pages.length) return;
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final safeIndex =
        (_selectedIndex >= 0 && _selectedIndex < _pages.length) ? _selectedIndex : 0;

    return Scaffold(
      // AppBar hanya muncul di halaman Home
      appBar: safeIndex == 0
          ? AppBar(
              title: const Text(
                'Absensi Karyawan',
                style: TextStyle(color: Colors.white),
              ),
              centerTitle: false,
              backgroundColor: const Color(0xFF005BBB),
              actions: [
                IconButton(
                  icon: const Icon(Icons.logout, color: Colors.white),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text("Konfirmasi Keluar"),
                        content: const Text(
                            "Apakah Anda yakin ingin keluar dari akun ini?"),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text("Batal"),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const LoginPage()),
                                (route) => false,
                              );
                            },
                            child: const Text(
                              "Keluar",
                              style: TextStyle(color: Colors.redAccent),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            )
          : null, // AppBar hilang di halaman lain
      body: IndexedStack(
        index: safeIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: safeIndex,
        onTap: _onItemTapped,
        selectedItemColor: const Color(0xFF005BBB),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.notifications), label: 'Notifikasi'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}

// ------------------- HomeBody -------------------
class HomeBody extends StatefulWidget {
  const HomeBody({super.key});

  @override
  State<HomeBody> createState() => _HomeBodyState();
}

class _HomeBodyState extends State<HomeBody> {
  bool isCheckedIn = false;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    const hariList = ["Senin", "Selasa", "Rabu", "Kamis", "Jumat", "Sabtu", "Minggu"];
    const bulanList = [
      "Januari",
      "Februari",
      "Maret",
      "April",
      "Mei",
      "Juni",
      "Juli",
      "Agustus",
      "September",
      "Oktober",
      "November",
      "Desember"
    ];
    final hari = hariList[now.weekday - 1];
    final tanggal = now.day;
    final bulan = bulanList[now.month - 1];
    final tahun = now.year;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(children: [
              CircleAvatar(
                radius: 32,
                backgroundColor: const Color(0xFF005BBB).withValues(alpha: 0.1),
                child: const Icon(Icons.person, size: 40, color: Color(0xFF005BBB)),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Hai, sela 👋",
                        style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
                    SizedBox(height: 4),
                    Text("Status Karyawan: Aktif", style: TextStyle(color: Colors.black54)),
                  ],
                ),
              ),
            ]),
            const SizedBox(height: 22),

            // Absensi Card
            Container(
              decoration: BoxDecoration(
                  color: const Color(0xFF005BBB), borderRadius: BorderRadius.circular(14)),
              padding: const EdgeInsets.all(18),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text("ABSENSI HARI INI",
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text("$hari, $tanggal $bulan $tahun",
                    style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.85), fontSize: 13)),
                const SizedBox(height: 12),
                Row(children: [
                  // Tombol Check In
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        final didCheckIn = await Navigator.push<bool>(
                          context,
                          MaterialPageRoute(builder: (_) => const AbsenPage()),
                        );
                        if (!mounted) return;
                        if (didCheckIn == true) {
                          setState(() => isCheckedIn = true);
                        }
                      },
                      icon: const Icon(Icons.check_circle),
                      label: const Text("Check In"),
                      style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12)),
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Tombol Check Out
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: isCheckedIn
                          ? () {
                              setState(() => isCheckedIn = false);
                              riwayatAbsensi.add(Absen(
                                  waktu: DateTime.now(),
                                  status: "Check Out",
                                  lokasi: "Kantor"));
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Berhasil Check Out"),
                                  backgroundColor: Colors.green,
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            }
                          : null,
                      icon: const Icon(Icons.logout),
                      label: const Text("Check Out"),
                      style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12)),
                    ),
                  ),
                ]),
              ]),
            ),
            const SizedBox(height: 22),

            // Riwayat Terakhir
            if (riwayatAbsensi.isNotEmpty) ...[
              const Text("Riwayat Terakhir",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                    color: const Color(0xFF005BBB).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10)),
                child: Row(children: [
                  const Icon(Icons.access_time, color: Color(0xFF005BBB)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                              "${riwayatAbsensi.last.status} • ${riwayatAbsensi.last.lokasi}",
                              style: const TextStyle(fontWeight: FontWeight.bold)),
                          Text(riwayatAbsensi.last.waktu.toString(),
                              style: const TextStyle(
                                  color: Colors.black54, fontSize: 12)),
                        ]),
                  ),
                ]),
              ),
              const SizedBox(height: 22),
            ],

            // Menu Kategori
            const Text("MENU KATEGORI", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(
                  child: _menuCard(Icons.list_alt, "Riwayat Absensi", () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const RiwayatAbsensiPage()));
              })),
              const SizedBox(width: 10),
              Expanded(child: _menuCard(Icons.event_note, "Cuti / Izin", () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (_) => const CutiPage()));
              })),
              const SizedBox(width: 10),
              Expanded(child: _menuCard(Icons.info_outline, "Informasi", () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (_) => const InformasiPage()));
              })),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _menuCard(IconData icon, String title, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        height: 100,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF005BBB).withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFF005BBB)),
        ),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, size: 30, color: const Color(0xFF005BBB)),
          const SizedBox(height: 8),
          Text(title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold)),
        ]),
      ),
    );
  }
}

// ------------------- Wrappers -------------------
class NotifikasiPageWrapper extends StatelessWidget {
  const NotifikasiPageWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    try {
      return const NotifikasiPage();
    } catch (_) {
      return const Center(child: Text('Notifikasi'));
    }
  }
}

class ProfilPageWrapper extends StatelessWidget {
  const ProfilPageWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    try {
      return const ProfilPage();
    } catch (_) {
      return const Center(child: Text('Profil'));
    }
  }
}
