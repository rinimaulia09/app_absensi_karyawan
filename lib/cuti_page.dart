import 'package:flutter/material.dart';

class CutiPage extends StatefulWidget {
  const CutiPage({super.key});

  @override
  State<CutiPage> createState() => _CutiPageState();
}

class _CutiPageState extends State<CutiPage> {
  // Awalnya kosong, hanya menampilkan cuti setelah diajukan
  final List<Map<String, String>> cutiList = [];

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Disetujui':
        return Colors.green;
      case 'Pending':
        return Colors.orange;
      case 'Ditolak':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'Disetujui':
        return Icons.check_circle;
      case 'Pending':
        return Icons.hourglass_top;
      case 'Ditolak':
        return Icons.cancel;
      default:
        return Icons.info;
    }
  }

  Color colorWithOpacity(Color color, double opacity) {
    int alpha = (opacity * 255).round();
    return color.withAlpha(alpha);
  }

  void _openCutiForm() {
    String jenisCuti = 'Cuti Tahunan'; // default value
    TextEditingController tanggalController = TextEditingController();
    // Default tanggal hari ini
    tanggalController.text =
        DateTime.now().toLocal().toString().split(' ')[0];

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setStateDialog) => AlertDialog(
          title: const Text('Ajukan Cuti / Izin'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                initialValue: jenisCuti, // gunakan initialValue
                decoration: const InputDecoration(
                  labelText: 'Jenis Cuti',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                      value: 'Cuti Tahunan', child: Text('Cuti Tahunan')),
                  DropdownMenuItem(
                      value: 'Cuti Khusus', child: Text('Cuti Khusus')),
                  DropdownMenuItem(
                      value: 'Izin Sakit', child: Text('Izin Sakit')),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setStateDialog(() {
                      jenisCuti = value;
                    });
                  }
                },
              ),
              const SizedBox(height: 16),
              TextField(
                controller: tanggalController,
                readOnly: true,
                decoration: const InputDecoration(
                    labelText: 'Tanggal',
                    border: OutlineInputBorder(),
                    suffixIcon: Icon(Icons.calendar_today)),
                onTap: () async {
                  DateTimeRange? pickedRange = await showDateRangePicker(
                    context: context,
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2100),
                    initialDateRange: DateTimeRange(
                      start: DateTime.now(),
                      end: DateTime.now().add(const Duration(days: 1)),
                    ),
                  );
                  if (pickedRange != null) {
                    setStateDialog(() {
                      tanggalController.text =
                          '${pickedRange.start.toLocal().toString().split(' ')[0]} - ${pickedRange.end.toLocal().toString().split(' ')[0]}';
                    });
                  }
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                // tombol Ajukan selalu bisa diklik karena jenisCuti default
                String status;
                switch (jenisCuti.toLowerCase()) {
                  case 'izin sakit':
                    status = 'Disetujui';
                    break;
                  case 'cuti khusus':
                    status = 'Pending';
                    break;
                  case 'cuti tahunan':
                    status = 'Ditolak';
                    break;
                  default:
                    status = 'Pending';
                }

                setState(() {
                  cutiList.add({
                    'jenis': jenisCuti,
                    'tanggal': tanggalController.text,
                    'status': status,
                  });
                });

                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF005BBB),
                foregroundColor: Colors.white,
              ),
              child: const Text('Ajukan'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Cuti & Izin',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF005BBB),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Tombol ajukan cuti baru
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _openCutiForm,
                icon: const Icon(Icons.add, color: Colors.white),
                label: const Text(
                  'Ajukan Cuti / Izin',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF005BBB),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Daftar cuti muncul hanya setelah diajukan
            Expanded(
              child: cutiList.isEmpty
                  ? const Center(
                      child: Text(
                        'Belum ada cuti / izin diajukan',
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      itemCount: cutiList.length,
                      itemBuilder: (context, index) {
                        final cuti = cutiList[index];
                        final statusColor = _getStatusColor(cuti['status']!);
                        final statusIcon = _getStatusIcon(cuti['status']!);

                        return Card(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          elevation: 3,
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                                vertical: 12, horizontal: 16),
                            leading: CircleAvatar(
                              backgroundColor: colorWithOpacity(statusColor, 0.2),
                              child: Icon(
                                statusIcon,
                                color: statusColor,
                              ),
                            ),
                            title: Text(
                              cuti['jenis']!,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            subtitle: Text(cuti['tanggal']!),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Status
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 4, horizontal: 8),
                                  decoration: BoxDecoration(
                                    color: colorWithOpacity(statusColor, 0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    cuti['status']!,
                                    style: TextStyle(
                                        color: statusColor,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                // Tombol hapus
                                IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.red),
                                  onPressed: () {
                                    setState(() {
                                      cutiList.removeAt(index);
                                    });
                                  },
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
