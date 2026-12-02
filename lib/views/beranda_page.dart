import 'package:flutter/material.dart';
import '../models/zakat_model.dart';
import 'form_zakat_page.dart';

class BerandaPage extends StatefulWidget {
  const BerandaPage({super.key});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  final List<ItemRiwayat> _riwayatList = [];

  Future<void> _navigasiKeForm(String jenisZakat) async {
    final hasil = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FormZakatPage(jenisZakat: jenisZakat),
      ),
    );

    if (hasil != null && hasil is ItemRiwayat) {
      setState(() {
        _riwayatList.insert(0, hasil);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Kalkulator Zakat Praktis',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Pilih Menu Zakat:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            _buildMenuButtonsRow(),
            const SizedBox(height: 20),
            const Divider(),
            const Text(
              'Riwayat Perhitungan:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Expanded(child: _buildRiwayatSection()),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuButtonsRow() {
    return Row(
      children: [
        Expanded(
          child: _tombolMenu(
            'Penghasilan',
            Icons.work,
            Colors.teal,
            () => _navigasiKeForm('Zakat Penghasilan'),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _tombolMenu(
            'Emas',
            Icons.monetization_on,
            Colors.amber.shade800,
            () => _navigasiKeForm('Zakat Emas'),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _tombolMenu(
            'Fidyah',
            Icons.restaurant,
            Colors.orange,
            () => _navigasiKeForm('Fidyah'),
          ),
        ),
      ],
    );
  }

  Widget _tombolMenu(
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, color: Colors.white, size: 16),
      label: Text(
        title,
        style: const TextStyle(fontSize: 12, color: Colors.white),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  Widget _buildRiwayatSection() {
    if (_riwayatList.isEmpty) {
      return const Center(
        child: Text(
          'Belum ada riwayat perhitungan.',
          style: TextStyle(color: Colors.grey),
        ),
      );
    }

    return ListView.builder(
      itemCount: _riwayatList.length,
      itemBuilder: (context, index) {
        final r = _riwayatList[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            title: Text(
              '${r.jenis} - ${formatRupiah(r.nominal)}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('${r.info}\nStatus: ${r.status}'),
            isThreeLine: true,
          ),
        );
      },
    );
  }
}
