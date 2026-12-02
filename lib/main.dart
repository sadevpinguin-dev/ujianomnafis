import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(const ZakatApp());
}

class ZakatApp extends StatelessWidget {
  const ZakatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kalkulator Zakat',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00796B),
          primary: const Color(0xFF00796B),
          secondary: const Color(0xFF26A69A),
        ),
        scaffoldBackgroundColor: const Color(0xFFF4F6F6),
        fontFamily: 'Roboto',
      ),
      home: const HomePage(),
    );
  }
}

// --- MODEL DATA RIWAYAT ---
class RiwayatZakat {
  final String jenis;
  final String keteranganInput;
  final double nominalZakat;
  final String status;
  final DateTime waktu;

  RiwayatZakat({
    required this.jenis,
    required this.keteranganInput,
    required this.nominalZakat,
    required this.status,
    required this.waktu,
  });
}

// --- HELPER FORMAT RUPIAH ---
String formatRupiah(double angka) {
  final formatter = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );
  return formatter.format(angka);
}

// ==========================================
// 1. HALAMAN UTAMA (PILIH JENIS & RIWAYAT)
// ==========================================
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<RiwayatZakat> _daftarRiwayat = [];

  void _bukaHalamanHitung(String jenisZakat) async {
    final hasil = await Navigator.push<RiwayatZakat>(
      context,
      MaterialPageRoute(
        builder: (context) => InputZakatPage(jenisZakat: jenisZakat),
      ),
    );

    // Otomatis simpan ke riwayat begitu data diterima dari halaman input
    if (hasil != null) {
      setState(() {
        _daftarRiwayat.insert(0, hasil);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Kalkulator Zakat & Fidyah',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: const Color(0xFF00796B),
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Pilih Jenis Perhitungan',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF004D40),
              ),
            ),
            const SizedBox(height: 12),

            _buildMenuCard(
              title: 'Zakat Penghasilan',
              subtitle:
                  '2.5% dari penghasilan bulanan (Nisab setara 85gr emas)',
              icon: Icons.account_balance_wallet_rounded,
              color: const Color(0xFF00796B),
              onTap: () => _bukaHalamanHitung('Zakat Penghasilan'),
            ),

            _buildMenuCard(
              title: 'Zakat Emas',
              subtitle: '2.5% dari emas simpanan (Nisab minimal 85 gram)',
              icon: Icons.monetization_on_rounded,
              color: const Color(0xFF00897B),
              onTap: () => _bukaHalamanHitung('Zakat Emas'),
            ),

            _buildMenuCard(
              title: 'Fidyah',
              subtitle: 'Pengganti puasa (Jumlah hari x Biaya makan per hari)',
              icon: Icons.rice_bowl_rounded,
              color: const Color(0xFF26A69A),
              onTap: () => _bukaHalamanHitung('Fidyah'),
            ),

            const SizedBox(height: 16),
            const Divider(thickness: 1.5, color: Color(0xFFD7CCC8)),
            const SizedBox(height: 8),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Riwayat Perhitungan',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF004D40),
                  ),
                ),
                if (_daftarRiwayat.isNotEmpty)
                  TextButton.icon(
                    onPressed: () {
                      setState(() {
                        _daftarRiwayat.clear();
                      });
                    },
                    icon: const Icon(
                      Icons.delete_sweep,
                      color: Colors.redAccent,
                      size: 20,
                    ),
                    label: const Text(
                      'Hapus Semua',
                      style: TextStyle(color: Colors.redAccent),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),

            Expanded(
              child: _daftarRiwayat.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.history_edu,
                            size: 64,
                            color: Colors.teal.shade200,
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Belum ada riwayat perhitungan.\nSilakan pilih menu di atas untuk mulai.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.grey, fontSize: 14),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: _daftarRiwayat.length,
                      itemBuilder: (context, index) {
                        final item = _daftarRiwayat[index];
                        return Card(
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          margin: const EdgeInsets.only(bottom: 12),
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: CircleAvatar(
                                radius: 24,
                                backgroundColor: const Color(0xFFE0F2F1),
                                child: const Icon(
                                  Icons.receipt_long,
                                  color: Color(0xFF00796B),
                                ),
                              ),
                              title: Text(
                                item.jenis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 4),
                                  Text(
                                    item.keteranganInput,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Status: ${item.status}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ],
                              ),
                              trailing: Text(
                                formatRupiah(item.nominalZakat),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                  color: Color(0xFF00796B),
                                ),
                              ),
                              isThreeLine: true,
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

  Widget _buildMenuCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 3,
      shadowColor: Colors.teal.withOpacity(0.2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 30, color: color),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Color(0xFF004D40),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================
// 2. HALAMAN INPUT & VALIDASI
// ==========================================
class InputZakatPage extends StatefulWidget {
  final String jenisZakat;

  const InputZakatPage({super.key, required this.jenisZakat});

  @override
  State<InputZakatPage> createState() => _InputZakatPageState();
}

class _InputZakatPageState extends State<InputZakatPage> {
  final _formKey = GlobalKey<FormState>();
  final _input1Controller = TextEditingController();
  final _input2Controller = TextEditingController();

  final double _hargaEmasPerGram = 1400000;

  @override
  void dispose() {
    _input1Controller.dispose();
    _input2Controller.dispose();
    super.dispose();
  }

  void _prosesHitung() {
    if (_formKey.currentState!.validate()) {
      double val1 = double.parse(_input1Controller.text);
      double val2 = _input2Controller.text.isNotEmpty
          ? double.parse(_input2Controller.text)
          : 0;

      double hasilZakat = 0;
      String status = '';
      String keterangan = '';

      if (widget.jenisZakat == 'Zakat Penghasilan') {
        double totalPenghasilan = val1 + val2;
        double nisabBulanan = (85 * _hargaEmasPerGram) / 12;

        keterangan = 'Total Pendapatan: ${formatRupiah(totalPenghasilan)}';
        if (totalPenghasilan >= nisabBulanan) {
          hasilZakat = totalPenghasilan * 0.025;
          status = 'Wajib Zakat (Mencapai Nisab)';
        } else {
          hasilZakat = 0;
          status = 'Belum Wajib Zakat (Di bawah Nisab)';
        }
      } else if (widget.jenisZakat == 'Zakat Emas') {
        keterangan = 'Berat Emas: $val1 gram';
        if (val1 >= 85) {
          hasilZakat = (val1 * val2) * 0.025;
          status = 'Wajib Zakat (Mencapai Nisab 85gr)';
        } else {
          hasilZakat = 0;
          status = 'Belum Wajib Zakat (Kurang dari 85gr)';
        }
      } else if (widget.jenisZakat == 'Fidyah') {
        hasilZakat = val1 * val2;
        keterangan = '${val1.toInt()} Hari x ${formatRupiah(val2)}';
        status = 'Wajib Bayar Fidyah';
      }

      final dataRiwayat = RiwayatZakat(
        jenis: widget.jenisZakat,
        keteranganInput: keterangan,
        nominalZakat: hasilZakat,
        status: status,
        waktu: DateTime.now(),
      );

      // Tampilkan Pop-Up Hasil Perhitungan
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            'Hasil ${widget.jenisZakat}',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF00796B),
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(keterangan, style: const TextStyle(fontSize: 14)),
              const SizedBox(height: 6),
              Text(
                'Status: $status',
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                  color: Colors.black87,
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12.0),
                child: Divider(thickness: 1),
              ),
              const Text(
                'Total Zakat yang harus dibayar:',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const SizedBox(height: 4),
              Text(
                formatRupiah(hasilZakat),
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF00796B),
                ),
              ),
            ],
          ),
          actions: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00796B),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
                Navigator.pop(context); // Tutup pop-up dialog
                Navigator.pop(
                  context,
                  dataRiwayat,
                ); // Otomatis kembali ke Home dan simpan ke riwayat
              },
              child: const Text('OK / Kembali'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    String label1 = '';
    String label2 = '';
    bool isInput2Optional = false;

    if (widget.jenisZakat == 'Zakat Penghasilan') {
      label1 = 'Gaji Bulanan (Rp)';
      label2 = 'Pendapatan Lain / Bonus (Rp)';
      isInput2Optional = true;
    } else if (widget.jenisZakat == 'Zakat Emas') {
      label1 = 'Berat Emas (Gram)';
      label2 = 'Harga Emas per Gram saat ini (Rp)';
    } else if (widget.jenisZakat == 'Fidyah') {
      label1 = 'Jumlah Hari Tidak Puasa';
      label2 = 'Biaya Makan 1x Sehari (Rp)';
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Hitung ${widget.jenisZakat}',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF00796B),
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFE0F2F1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFB2DFDB)),
                ),
                child: Text(
                  'Silakan masukkan data pada kolom di bawah ini untuk menghitung ${widget.jenisZakat.toLowerCase()}.',
                  style: const TextStyle(
                    color: Color(0xFF004D40),
                    fontSize: 13,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              TextFormField(
                controller: _input1Controller,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d*')),
                ],
                decoration: InputDecoration(
                  labelText: label1,
                  prefixIcon: const Icon(Icons.edit, color: Color(0xFF00796B)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: Color(0xFF00796B),
                      width: 2,
                    ),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Kolom ini wajib diisi!';
                  }
                  if (double.tryParse(value) == null ||
                      double.parse(value) <= 0) {
                    return 'Masukkan angka yang valid (lebih dari 0)!';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _input2Controller,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d*')),
                ],
                decoration: InputDecoration(
                  labelText: label2,
                  helperText: isInput2Optional
                      ? 'Opsional (boleh dikosongkan jika tidak ada)'
                      : null,
                  prefixIcon: const Icon(
                    Icons.edit_outlined,
                    color: Color(0xFF00796B),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: Color(0xFF00796B),
                      width: 2,
                    ),
                  ),
                ),
                validator: (value) {
                  if (!isInput2Optional && (value == null || value.isEmpty)) {
                    return 'Kolom ini wajib diisi!';
                  }
                  if (value != null && value.isNotEmpty) {
                    if (double.tryParse(value) == null ||
                        double.parse(value) < 0) {
                      return 'Masukkan angka yang valid!';
                    }
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: _prosesHitung,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00796B),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                ),
                child: const Text(
                  'HITUNG SEKARANG',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
