import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/bill_provider.dart';
import '../utils/currency.dart';
import '../utils/date_format.dart';
import '../widgets/share_list.dart';
import 'create_bill_screen.dart';

class BillDetailScreen extends StatelessWidget {
  final String billId;

  const BillDetailScreen({super.key, required this.billId});

  Future<void> _delete(BuildContext context, String title) async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: const Text('Hapus tagihan?'),
        content: Text('Tagihan "$title" akan dihapus permanen.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialog, false), child: const Text('Batal')),
          FilledButton(onPressed: () => Navigator.pop(dialog, true), child: const Text('Hapus')),
        ],
      ),
    );
    if (yes != true || !context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    context.read<BillProvider>().deleteBill(billId);
    Navigator.pop(context);
    messenger.showSnackBar(const SnackBar(content: Text('Tagihan dihapus')));
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BillProvider>();
    final matches = provider.bills.where((b) => b.id == billId).toList();
    if (matches.isEmpty) {
      return Scaffold(appBar: AppBar(), body: const Center(child: Text('Tagihan tidak ditemukan')));
    }
    final bill = matches.first;

    final extras = <String>[
      if (bill.useTax) 'Pajak ${bill.taxPercent.toStringAsFixed(0)}%',
      if (bill.useCharge)
        bill.chargeIsPercent
            ? 'Charge ${bill.chargeValue.toStringAsFixed(0)}%'
            : 'Charge ${rupiah(bill.chargeValue.round())} (dibagi rata)',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Tagihan'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _delete(context, bill.title),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(bill.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(tanggal(bill.date), style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              Chip(label: Text(bill.paid ? 'Lunas' : 'Belum lunas')),
              for (final e in extras) Chip(label: Text(e)),
            ],
          ),
          const SizedBox(height: 12),
          ShareList(shares: bill.shares),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () => provider.togglePaid(bill.id),
            icon: Icon(bill.paid ? Icons.undo : Icons.check),
            label: Text(bill.paid ? 'Tandai belum lunas' : 'Tandai lunas'),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () {
              provider.loadForEdit(bill);
              Navigator.push(context, MaterialPageRoute(builder: (_) => const CreateBillScreen()));
            },
            icon: const Icon(Icons.edit_outlined),
            label: const Text('Ubah tagihan'),
          ),
        ],
      ),
    );
  }
}
