import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/bill_provider.dart';
import '../utils/currency.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bill = context.watch<BillProvider>();
    final shares = bill.shares;
    final total = shares.fold(0, (sum, s) => sum + s.total);

    return Scaffold(
      appBar: AppBar(title: const Text('Hasil Pembagian')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(bill.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          for (final s in shares)
            Card(
              child: ListTile(
                title: Text(s.name),
                subtitle: Text(
                    'Pesanan ${rupiah(s.subtotal)}\nPajak ${rupiah(s.tax)}\nCharge ${rupiah(s.charge)}'),
                trailing: Text(rupiah(s.total),
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
          ListTile(
            title: const Text('Total semua'),
            trailing: Text(rupiah(total),
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
