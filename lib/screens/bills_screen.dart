import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/bill_provider.dart';
import '../widgets/bill_list.dart';
import 'create_bill_screen.dart';

class BillsScreen extends StatelessWidget {
  const BillsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tagihan')),
      body: const BillList(
        paid: false,
        emptyText: 'Belum ada tagihan.\nTekan tombol Buat untuk mulai.',
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          context.read<BillProvider>().reset();
          Navigator.push(context, MaterialPageRoute(builder: (_) => const CreateBillScreen()));
        },
        icon: const Icon(Icons.add),
        label: const Text('Buat'),
      ),
    );
  }
}
