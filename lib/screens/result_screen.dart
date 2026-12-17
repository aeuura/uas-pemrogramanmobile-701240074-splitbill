import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/bill_provider.dart';
import '../widgets/share_list.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  void _save(BuildContext context) {
    final provider = context.read<BillProvider>();
    final messenger = ScaffoldMessenger.of(context);
    final text = provider.isEditing ? 'Perubahan disimpan' : 'Tagihan disimpan';
    provider.saveDraft();
    Navigator.of(context).popUntil((route) => route.isFirst);
    messenger.showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    final bill = context.watch<BillProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Hasil Pembagian')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(bill.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          ShareList(shares: bill.shares),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: () => _save(context),
            child: Text(bill.isEditing ? 'Simpan Perubahan' : 'Simpan Tagihan'),
          ),
        ),
      ),
    );
  }
}
