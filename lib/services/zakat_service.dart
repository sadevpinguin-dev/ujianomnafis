class ZakatService {
  // Logika Hitung Zakat Penghasilan
  static Map<String, dynamic> hitungZakatPenghasilan(double val1, double val2) {
    double total = val1 + val2;
    double nisabBulan =
        (85 * 1400000) / 12; // Standar nisab emas per tahun dibagi 12
    String info = 'Total Pendapatan: $total';
    double zakat = 0;
    String status = '';

    if (total >= nisabBulan) {
      zakat = total * 0.025;
      status = 'Wajib Zakat (Mencapai Nisab)';
    } else {
      status = 'Belum Wajib (Di bawah Nisab)';
    }
    return {'zakat': zakat, 'status': status, 'info': info};
  }

  // Logika Hitung Zakat Emas
  static Map<String, dynamic> hitungZakatEmas(double gram, double hargaEmas) {
    String info = 'Berat Emas: $gram gram';
    double zakat = 0;
    String status = '';

    if (gram >= 85) {
      zakat = (gram * hargaEmas) * 0.025;
      status = 'Wajib Zakat (Mencapai Nisab 85gr)';
    } else {
      status = 'Belum Wajib (< 85 gram)';
    }
    return {'zakat': zakat, 'status': status, 'info': info};
  }

  // Logika Hitung Fidyah
  static Map<String, dynamic> hitungFidyah(double hari, double biayaMakan) {
    double zakat = hari * biayaMakan;
    String info = '${hari.toInt()} Hari x $biayaMakan';
    String status = 'Wajib Bayar Fidyah';
    return {'zakat': zakat, 'status': status, 'info': info};
  }
}
