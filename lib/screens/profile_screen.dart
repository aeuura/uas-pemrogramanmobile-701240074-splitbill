import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/bill_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bills = context.watch<BillProvider>().bills;
    final paid = bills.where((b) => b.paid).length;

    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Center(
            child: CircleAvatar(
              radius: 40,
              backgroundColor: Color(0xFFC2410C),
              child: Icon(Icons.person, size: 44, color: Colors.white),
            ),
          ),
          const SizedBox(height: 12),
          const Center(
            child: Text('Pengguna SplitBill', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 24),
          Card(
            color: Colors.white,
            elevation: 0,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.receipt_long_outlined),
                  title: const Text('Tagihan dibuat'),
                  trailing: Text('${bills.length}'),
                ),
                ListTile(
                  leading: const Icon(Icons.check_circle_outline),
                  title: const Text('Tagihan lunas'),
                  trailing: Text('$paid'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const Card(
            color: Colors.white,
            elevation: 0,
            child: ListTile(
              leading: Icon(Icons.info_outline),
              title: Text('Tentang aplikasi'),
              subtitle: Text('SplitBill versi 1.0.0'),
            ),
          ),
        ],
      ),
    );
  }
}