import 'package:flutter/material.dart';
import 'package:ujian_omnafis/views/beranda_page.dart';
import 'views/beranda_page.dart';

void main() => runApp(const ZakatApp());

class ZakatApp extends StatelessWidget {
  const ZakatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kalkulator Zakat',
      theme: ThemeData(primarySwatch: Colors.teal, useMaterial3: true),
      home: const BerandaPage(),
    );
  }
}
