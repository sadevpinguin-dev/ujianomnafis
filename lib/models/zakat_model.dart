import 'package:intl/intl.dart';

// Model Data untuk Riwayat
class ItemRiwayat {
  final String jenis;
  final String info;
  final double nominal;
  final String status;

  ItemRiwayat({
    required this.jenis,
    required this.info,
    required this.nominal,
    required this.status,
  });
}

// Fungsi Helper: Format Angka ke Rupiah
String formatRupiah(double val) {
  return NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  ).format(val);
}
