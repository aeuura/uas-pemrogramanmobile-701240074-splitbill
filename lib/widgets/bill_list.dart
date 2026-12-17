import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/bill_provider.dart';
import '../screens/bill_detail_screen.dart';
import '../utils/currency.dart';
import '../utils/date_format.dart';
import 'state_view.dart';

class BillList extends StatefulWidget {
  final bool paid;
  final String emptyText;

  const BillList({super.key, required this.paid, required this.emptyText});

  @override
  State<BillList> createState() => _BillListState();
}

class _BillListState extends State<BillList> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BillProvider>();
    if (provider.isLoading) return const StateView.loading();
    if (provider.error != null) {
      return StateView.error(message: provider.error!, onRetry: provider.loadBills);
    }

    final all = widget.paid ? provider.paidBills : provider.unpaidBills;
    if (all.isEmpty) return StateView.empty(message: widget.emptyText);

    final bills = all
        .where((b) => b.title.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: TextField(
            onChanged: (v) => setState(() => _query = v),
            decoration: const InputDecoration(
              hintText: 'Cari tagihan',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
          ),
        ),
        Expanded(
          child: bills.isEmpty
              ? const StateView.empty(message: 'Tagihan tidak ditemukan.', icon: Icons.search_off)
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: bills.length,
                  itemBuilder: (context, index) {
                    final bill = bills[index];
                    return Card(
                      color: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                        side: const BorderSide(color: Colors.black12),
                      ),
                      child: ListTile(
                        leading: const Icon(Icons.receipt_long, color: Color(0xFF4F46E5)),
                        title: Text(bill.title),
                        subtitle: Text('${tanggal(bill.date)} • ${bill.members.length} anggota'),
                        trailing: Text(rupiah(bill.total), style: const TextStyle(fontWeight: FontWeight.bold)),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => BillDetailScreen(billId: bill.id)),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}