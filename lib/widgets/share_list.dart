import 'package:flutter/material.dart';
import '../utils/calculator.dart';
import '../utils/currency.dart';

class ShareList extends StatelessWidget {
  final List<Share> shares;

  const ShareList({super.key, required this.shares});

  @override
  Widget build(BuildContext context) {
    final total = shares.fold(0, (sum, s) => sum + s.total);
    return Column(
      children: [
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
    );
  }
}
