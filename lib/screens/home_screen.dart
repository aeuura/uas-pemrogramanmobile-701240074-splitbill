import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/bill_provider.dart';
import '../providers/profile_provider.dart';
import '../utils/currency.dart';
import '../utils/date_format.dart';
import '../widgets/state_view.dart';
import '../widgets/summary_card.dart';
import 'bill_detail_screen.dart';
import 'create_bill_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _bg = Color(0xFFFFF7ED);
  static const _text = Color(0xFF3B2A20);
  static const _muted = Color(0xFF7A5B49);
  static const _accent = Color(0xFFC2410C);

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BillProvider>();
    final bills = provider.bills;
    final name = context.watch<ProfileProvider>().name;

    // Anggota dihitung berdasarkan nama yang berbeda
    final memberCount = bills
        .expand((b) => b.members.map((m) => m.name.trim().toLowerCase()))
        .toSet()
        .length;
    final recent = bills.take(3).toList();

    return ColoredBox(
      color: _bg,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: _accent,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.receipt_long, color: Colors.white),
              ),
              const SizedBox(width: 10),
              const Text(
                'SplitBill',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: _text),
              ),
            ],
          ),
          const SizedBox(height: 18),
                    Text(
            name.isEmpty ? 'Halo, selamat datang' : 'Halo, $name',
            style: const TextStyle(fontSize: 15, color: _muted),
          ),
          const SizedBox(height: 4),
          const Text(
            'Bagi tagihan tanpa ribet',
            style: TextStyle(fontSize: 30, height: 1.15, fontWeight: FontWeight.w800, color: _text),
          ),
          const SizedBox(height: 8),
          const Text(
            'Catat pesanan tiap orang, dan hasilnya langsung terbagi adil.',
            style: TextStyle(fontSize: 15, height: 1.4, color: _muted),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: SummaryCard(
                  value: '${bills.length}',
                  label: 'Total tagihan',
                  background: const Color(0xFFFDE68A),
                  labelColor: const Color(0xFF5B4210),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SummaryCard(
                  value: '$memberCount',
                 label: 'Total teman',
                  background: const Color(0xFFFFD9C2),
                  labelColor: const Color(0xFF7C2D12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: _accent,
              borderRadius: BorderRadius.circular(26),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                 'Ada tagihan bersama?',
                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Masukkan nama teman dan pesanannya, Pajak dan biaya layanan dihitung otomatis.',
                  style: TextStyle(color: Colors.white, fontSize: 14, height: 1.4),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF7C2D12),
                    minimumSize: const Size(0, 44),
                    padding: const EdgeInsets.symmetric(horizontal: 22),
                  ),
                  onPressed: () {
                    context.read<BillProvider>().reset();
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CreateBillScreen()),
                    );
                  },
                  child: const Text('Buat tagihan', style: TextStyle(fontWeight: FontWeight.w800)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Text(
           'Tagihan terbaru',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: _text),
          ),
          const SizedBox(height: 10),
          if (recent.isEmpty)
            const StateView.empty(message: 'Belum ada tagihan.\nBuat yang pertama dan bagi dengan adil.')
          else
            for (final bill in recent)
              Container(
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  title: Text(bill.title, style: const TextStyle(fontWeight: FontWeight.w700, color: _text)),
                  subtitle: Text(tanggal(bill.date), style: const TextStyle(fontSize: 12, color: _muted)),
                  trailing: Text(
                    rupiah(bill.total),
                    style: const TextStyle(fontWeight: FontWeight.w800, color: _text),
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => BillDetailScreen(billId: bill.id)),
                  ),
                ),
              ),
        ],
      ),
    );
  }
}