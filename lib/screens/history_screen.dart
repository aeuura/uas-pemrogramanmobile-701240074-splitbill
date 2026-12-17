import 'package:flutter/material.dart';
import '../widgets/bill_list.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat')),
      body: const BillList(
        paid: true,
        emptyText: 'Belum ada riwayat.\nTagihan yang sudah lunas akan muncul di sini.',
      ),
    );
  }
}
