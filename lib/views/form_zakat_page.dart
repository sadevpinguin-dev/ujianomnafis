import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/zakat_model.dart';
import '../services/zakat_service.dart';

class FormZakatPage extends StatefulWidget {
  final String jenisZakat;
  const FormZakatPage({super.key, required this.jenisZakat});

  @override
  State<FormZakatPage> createState() => _FormZakatPageState();
}

class _FormZakatPageState extends State<FormZakatPage> {
  final _formKey = GlobalKey<FormState>();
  final _c1 = TextEditingController();
  final _c2 = TextEditingController();

  @override
  void dispose() {
    _c1.dispose();
    _c2.dispose();
    super.dispose();
  }

  void _prosesHitung() {
    if (_formKey.currentState!.validate()) {
      double val1 = double.parse(_c1.text);
      double val2 = _c2.text.isNotEmpty ? double.parse(_c2.text) : 0;

      Map<String, dynamic> hasilHitung;

      // Memanggil fungsi dari ZakatService
      if (widget.jenisZakat == 'Zakat Penghasilan') {
        hasilHitung = ZakatService.hitungZakatPenghasilan(val1, val2);
      } else if (widget.jenisZakat == 'Zakat Emas') {
        hasilHitung = ZakatService.hitungZakatEmas(val1, val2);
      } else {
        hasilHitung = ZakatService.hitungFidyah(val1, val2);
      }

      final itemBaru = ItemRiwayat(
        jenis: widget.jenisZakat,
        info: hasilHitung['info'],
        nominal: hasilHitung['zakat'],
        status: hasilHitung['status'],
      );

      _tampilkanDialogHasil(itemBaru);
    }
  }

  void _tampilkanDialogHasil(ItemRiwayat hasil) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text('Hasil ${widget.jenisZakat}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(hasil.info),
            const SizedBox(height: 4),
            Text('Status: ${hasil.status}'),
            const Divider(),
            const Text(
              'Jumlah Zakat:',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
            Text(
              formatRupiah(hasil.nominal),
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Tutup dialog
              Navigator.pop(context, hasil); // Kembali ke Beranda & bawa data
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isPenghasilan = widget.jenisZakat == 'Zakat Penghasilan';
    bool isEmas = widget.jenisZakat == 'Zakat Emas';

    String label1 = isPenghasilan
        ? 'Gaji / Pendapatan Utama (Rp)'
        : (isEmas ? 'Berat Emas (Gram)' : 'Jumlah Hari Tidak Puasa');
    String label2 = isPenghasilan
        ? 'Pendapatan Lain / Bonus (Rp)'
        : (isEmas ? 'Harga Emas/Gram Saat Ini (Rp)' : 'Biaya Makan 1x (Rp)');

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.jenisZakat),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildInputTextField(
                controller: _c1,
                label: label1,
                isRequired: true,
              ),
              const SizedBox(height: 12),
              _buildInputTextField(
                controller: _c2,
                label: label2,
                isRequired: isEmas || !isPenghasilan,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _prosesHitung,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('HITUNG SEKARANG'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputTextField({
    required TextEditingController controller,
    required String label,
    required bool isRequired,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d*')),
      ],
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      validator: (v) {
        if (isRequired && (v == null || v.isEmpty)) {
          return 'Kolom ini wajib diisi!';
        }
        return null;
      },
    );
  }
}
