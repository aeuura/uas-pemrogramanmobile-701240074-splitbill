import 'package:flutter/material.dart';
import '../widgets/summary_card.dart';
import 'package:provider/provider.dart';
import '../providers/bill_provider.dart';
import 'create_bill_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _primary = Color(0xFF4F46E5);
  static const _navy = Color(0xFF172554);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: _primary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.receipt_long, color: Colors.white),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('SplitBill', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  Text('Bagi tagihan jadi lebih mudah', style: TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ),
            const Icon(Icons.notifications_none),
          ],
        ),
        const SizedBox(height: 28),
        const Text('Halo, Selamat Datang! 👋', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Yuk, kelola dan bagi tagihanmu bersama teman.', style: TextStyle(color: Colors.grey)),
        const SizedBox(height: 24),
        // Angka masih contoh, nanti diambil dari database
        const Row(
          children: [
            Expanded(
              child: SummaryCard(icon: Icons.receipt, color: _primary, value: '12', label: 'Total Tagihan'),
            ),
            SizedBox(width: 12),
            Expanded(
              child: SummaryCard(icon: Icons.people_outline, color: Colors.teal, value: '28', label: 'Total Anggota'),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: _navy, borderRadius: BorderRadius.circular(18)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Punya tagihan bersama?', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Catat pesanan dan hitung pembayaran setiap orang dengan mudah.', style: TextStyle(color: Colors.white70, fontSize: 12)),
              const SizedBox(height: 16),
              FilledButton.icon(
                style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: _navy),
                onPressed: () {
  context.read<BillProvider>().reset();
  Navigator.push(context, MaterialPageRoute(builder: (_) => const CreateBillScreen()));
},
                icon: const Icon(Icons.add),
                label: const Text('Buat Tagihan'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        const Text('Aktivitas Terbaru', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        const Card(
          color: Colors.white,
          elevation: 0,
          child: ListTile(
            leading: Icon(Icons.receipt_long, color: _primary),
            title: Text('Makan Bareng'),
            subtitle: Text('12 Desember 2026'),
            trailing: Text('Rp110.000', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ),
      ],
    );
  }
}
