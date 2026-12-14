
import 'package:flutter/material.dart';

void main() {
  runApp(const SplitBillApp());
}

const Color navy = Color(0xFF172554);
const Color primary = Color(0xFF4F46E5);
const Color bgColor = Color(0xFFF8FAFC);

class SplitBillApp extends StatelessWidget {
  const SplitBillApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SplitBill',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: bgColor,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primary,
        ),
        fontFamily: 'Roboto',
      ),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selectedIndex = 0;
  final List<Map<String, dynamic>> savedBills = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: selectedIndex == 0
          ? DashboardPage(
              onSave: (bill) {
                setState(() {
                  savedBills.add(bill);
                });
              },
            )
          : selectedIndex == 1
              ? BillsPage(bills: savedBills)
              : selectedIndex == 2
                  ? const HistoryPage()
                  : const ProfilePage(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFE0E7FF),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: primary),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            label: 'Tagihan',
          ),
          NavigationDestination(
            icon: Icon(Icons.history),
            label: 'Riwayat',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

// HALAMAN DASHBOARD
class DashboardPage extends StatelessWidget {
  final void Function(Map<String, dynamic>) onSave;

  const DashboardPage({
    super.key,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(11),
                  decoration: BoxDecoration(
                    color: primary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.receipt_long,
                    color: Colors.white,
                    size: 25,
                  ),
                ),
                const SizedBox(width: 10),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'SplitBill',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: navy,
                      ),
                    ),
                    Text(
                      'Bagi tagihan jadi lebih mudah',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.notifications_none),
                ),
              ],
            ),

            const SizedBox(height: 28),

            const Text(
              'Halo, Selamat Datang! 👋',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: navy,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Yuk, kelola dan bagi tagihanmu bersama teman.',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 25),

            // KARTU RINGKASAN
            Row(
              children: [
                Expanded(
                  child: SummaryCard(
                    title: 'Total Tagihan',
                    value: '12',
                    icon: Icons.receipt,
                    color: primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SummaryCard(
                    title: 'Total Anggota',
                    value: '28',
                    icon: Icons.people_alt_outlined,
                    color: Colors.teal,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // TOMBOL BUAT TAGIHAN
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: navy,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Punya tagihan bersama?',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 7),
                  const Text(
                    'Catat pesanan dan hitung pembayaran '
                    'setiap orang dengan mudah.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CreateBillPage(
                            onSave: onSave,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Buat Tagihan'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: navy,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // AKTIVITAS TERBARU
            const Text(
              'Aktivitas Terbaru',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: navy,
              ),
            ),
            const SizedBox(height: 13),

            const BillCard(
              name: 'Makan Bareng',
              date: '12 Desember 2026',
              amount: 'Rp110.000',
            ),
            const BillCard(
              name: 'Nongkrong Cafe',
              date: '10 Desember 2026',
              amount: 'Rp90.000',
            ),
            const BillCard(
              name: 'Belanja Kebutuhan',
              date: '8 Desember 2026',
              amount: 'Rp200.000',
            ),
          ],
        ),
      ),
    );
  }
}

// KARTU RINGKASAN
class SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const SummaryCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 27),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: navy,
            ),
          ),
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}

// KARTU TAGIHAN
class BillCard extends StatelessWidget {
  final String name;
  final String date;
  final String amount;

  const BillCard({
    super.key,
    required this.name,
    required this.date,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 11),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFEEF2FF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.receipt_long,
              color: primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: navy,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  date,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          Text(
            amount,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: navy,
            ),
          ),
        ],
      ),
    );
  }
}

// HALAMAN TAGIHAN
// HALAMAN TAGIHAN
class BillsPage extends StatelessWidget {
  final List<Map<String, dynamic>> bills;

  const BillsPage({
    super.key,
    required this.bills,
  });

  String rupiah(double value) {
    return 'Rp${value.round()}';
  }

  String formatDate(DateTime date) {
    const months = [
      'Januari', 'Februari', 'Maret', 'April',
      'Mei', 'Juni', 'Juli', 'Agustus',
      'September', 'Oktober', 'November', 'Desember'
    ];

    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tagihan',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: navy,
      ),
      body: bills.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.receipt_long_outlined,
                    size: 65,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 15),
                  Text(
                    'Belum Ada Tagihan',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: navy,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Tagihan yang kamu buat akan muncul di sini.',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: bills.length,
              itemBuilder: (context, index) {
                final bill = bills[index];

                return InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailBillPage(bill: bill),
                      ),
                    );
                  },
                  child: BillCard(
                    name: bill['name'],
                    date: formatDate(bill['date']),
                    amount: rupiah((bill['total'] as num).toDouble()),
                  ),
                );
              },
            ),
    );
  }
}


// HALAMAN DETAIL TAGIHAN
class DetailBillPage extends StatelessWidget {
  final Map<String, dynamic> bill;

  const DetailBillPage({super.key, required this.bill});

  String rupiah(num value) => 'Rp${value.round()}';

  String formatDate(DateTime date) {
    const months = [
      'Januari', 'Februari', 'Maret', 'April',
      'Mei', 'Juni', 'Juli', 'Agustus',
      'September', 'Oktober', 'November', 'Desember'
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final items = (bill['items'] as List? ?? [])
        .cast<Map<String, dynamic>>();
    final members = (bill['members'] as List? ?? []).cast<String>();
    final date = bill['date'] as DateTime;
    final subtotal = (bill['subtotal'] as num?) ?? 0;
    final tax = (bill['tax'] as num?) ?? 0;
    final service = (bill['service'] as num?) ?? 0;
    final total = (bill['total'] as num?) ?? 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Detail Tagihan',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: navy,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: navy,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Nama Tagihan',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    bill['name'] ?? 'Tagihan',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    formatDate(date),
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Daftar Pesanan',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: navy,
              ),
            ),
            const SizedBox(height: 10),
            if (items.isEmpty)
              const Text('Belum ada pesanan.')
            else
              ...items.map((item) {
                final qty = (item['qty'] as num?) ?? 1;
                final price = (item['price'] as num?) ?? 0;
                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 9),
                  child: ListTile(
                    title: Text(
                      item['name'] ?? '-',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      '${item['member'] ?? '-'} • $qty porsi',
                    ),
                    trailing: Text(
                      rupiah(price * qty),
                      style: const TextStyle(
                        color: navy,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              }),
            const SizedBox(height: 20),
            const Text(
              'Anggota',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: navy,
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: members
                  .map((member) => Chip(
                        avatar: const Icon(Icons.person, size: 17),
                        label: Text(member),
                        backgroundColor: const Color(0xFFEEF2FF),
                      ))
                  .toList(),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                children: [
                  _detailRow('Subtotal', rupiah(subtotal)),
                  const SizedBox(height: 12),
                  _detailRow('Pajak', rupiah(tax)),
                  const SizedBox(height: 12),
                  _detailRow('Service Charge', rupiah(service)),
                  const Divider(height: 25),
                  _detailRow(
                    'Total Tagihan',
                    rupiah(total),
                    bold: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value, {bool bold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            color: bold ? navy : Colors.black87,
            fontSize: bold ? 16 : 14,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: bold ? primary : Colors.black87,
            fontSize: bold ? 18 : 14,
          ),
        ),
      ],
    );
  }
}

// HALAMAN RIWAYAT
class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimplePage(
      title: 'Riwayat Tagihan',
      subtitle: 'Lihat catatan tagihan sebelumnya.',
      icon: Icons.history,
    );
  }
}

// HALAMAN PROFIL
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimplePage(
      title: 'Profil',
      subtitle: 'Informasi akun pengguna.',
      icon: Icons.person_outline,
    );
  }
}

class SimplePage extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const SimplePage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 65, color: primary),
            const SizedBox(height: 15),
            Text(
              title,
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: navy,
              ),
            ),
            const SizedBox(height: 8),
            Text(subtitle),
          ],
        ),
      ),
    );
  }
}

// HALAMAN BUAT TAGIHAN (TAHAP SELANJUTNYA)

class CreateBillPage extends StatefulWidget {
  final void Function(Map<String, dynamic>) onSave;

  const CreateBillPage({
    super.key,
    required this.onSave,
  });

  @override
  State<CreateBillPage> createState() => _CreateBillPageState();
}

class _CreateBillPageState extends State<CreateBillPage> {
  final billController = TextEditingController();
  final itemController = TextEditingController();
  final priceController = TextEditingController();

  final taxController = TextEditingController(text: '10');
  final serviceController = TextEditingController(text: '5');

  final List<String> members = ['Aulia', 'Putri', 'Wahyu'];
  String selectedMember = 'Aulia';

  final List<Map<String, dynamic>> items = [];

  bool useTax = false;
  bool useService = false;

  double get subtotal {
    return items.fold(
      0,
      (sum, item) => sum + item['price'] * item['qty'],
    );
  }

  double get tax {
    return useTax
        ? subtotal * (double.tryParse(taxController.text) ?? 0) / 100
        : 0;
  }

  double get service {
    return useService
        ? subtotal *
            (double.tryParse(serviceController.text) ?? 0) /
            100
        : 0;
  }

  double get total => subtotal + tax + service;

  String rupiah(double value) {
    return 'Rp${value.round().toString()}';
  }

  void addItem() {
    final name = itemController.text.trim();
    final price = double.tryParse(priceController.text) ?? 0;

    if (name.isEmpty || price <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Isi nama dan harga pesanan terlebih dahulu.'),
        ),
      );
      return;
    }

    setState(() {
      items.add({
        'name': name,
        'price': price,
        'qty': 1,
        'member': selectedMember,
      });

      itemController.clear();
      priceController.clear();
    });
  }

  @override
  void dispose() {
    billController.dispose();
    itemController.dispose();
    priceController.dispose();
    taxController.dispose();
    serviceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Buat Tagihan',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: navy,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Buat Tagihan Baru',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: navy,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Masukkan pesanan dan bagi biaya bersama temanmu.',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 25),

            // INFORMASI TAGIHAN
            const Text(
              '1. Informasi Tagihan',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: navy,
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: billController,
              decoration: InputDecoration(
                labelText: 'Nama Tagihan',
                hintText: 'Contoh: Makan Bareng',
                prefixIcon: const Icon(Icons.receipt_long),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // ANGGOTA
            const Text(
              '2. Anggota Tagihan',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: navy,
              ),
            ),
            const SizedBox(height: 10),

            Wrap(
              spacing: 8,
              children: members.map((member) {
                return Chip(
                  avatar: const Icon(
                    Icons.person,
                    size: 17,
                  ),
                  label: Text(member),
                  backgroundColor: const Color(0xFFEEF2FF),
                );
              }).toList(),
            ),

            const SizedBox(height: 25),

            // DAFTAR PESANAN
            const Text(
              '3. Daftar Pesanan',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: navy,
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: itemController,
              decoration: InputDecoration(
                labelText: 'Nama Makanan / Minuman',
                hintText: 'Contoh: Nasi Goreng',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: priceController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Harga Satuan',
                hintText: 'Contoh: 25000',
                prefixText: 'Rp ',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 12),

            DropdownButtonFormField<String>(
              value: selectedMember,
              decoration: InputDecoration(
                labelText: 'Dipesan Oleh',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: members.map((member) {
                return DropdownMenuItem(
                  value: member,
                  child: Text(member),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedMember = value;
                  });
                }
              },
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: addItem,
                icon: const Icon(Icons.add),
                label: const Text('Tambah Pesanan'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(15),
                ),
              ),
            ),

            const SizedBox(height: 15),

            ...items.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;

              return Card(
                color: Colors.white,
                child: ListTile(
                  title: Text(
                    item['name'],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    '${item['member']} • ${item['qty']} porsi',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(rupiah(
                        item['price'] * item['qty'],
                      )),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            items.removeAt(index);
                          });
                        },
                        icon: const Icon(
                          Icons.delete_outline,
                          color: Colors.red,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),

            const SizedBox(height: 25),

            // PAJAK DAN SERVICE
            const Text(
              '4. Biaya Tambahan (Opsional)',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: navy,
              ),
            ),
            const SizedBox(height: 10),

            Card(
              color: Colors.white,
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text('Pajak'),
                    subtitle: const Text(
                      'Aktifkan jika restoran mengenakan pajak.',
                    ),
                    value: useTax,
                    onChanged: (value) {
                      setState(() {
                        useTax = value;
                      });
                    },
                  ),
                  if (useTax)
                    Padding(
                      padding: const EdgeInsets.all(15),
                      child: TextField(
                        controller: taxController,
                        keyboardType: TextInputType.number,
                        onChanged: (_) => setState(() {}),
                        decoration: const InputDecoration(
                          labelText: 'Pajak (%)',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: const Text('Service Charge'),
                    subtitle: const Text(
                      'Aktifkan jika ada biaya layanan.',
                    ),
                    value: useService,
                    onChanged: (value) {
                      setState(() {
                        useService = value;
                      });
                    },
                  ),
                  if (useService)
                    Padding(
                      padding: const EdgeInsets.all(15),
                      child: TextField(
                        controller: serviceController,
                        keyboardType: TextInputType.number,
                        onChanged: (_) => setState(() {}),
                        decoration: const InputDecoration(
                          labelText: 'Service Charge (%)',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // RINGKASAN
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFFEEF2FF),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Ringkasan Tagihan',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: navy,
                    ),
                  ),
                  const SizedBox(height: 15),
                  summaryRow('Subtotal', subtotal),
                  summaryRow('Pajak', tax),
                  summaryRow('Service Charge', service),
                  const Divider(),
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Total Tagihan',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        rupiah(total),
                        style: const TextStyle(
                          color: primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (billController.text.trim().isEmpty || items.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Isi nama tagihan dan tambahkan pesanan.',
                        ),
                      ),
                    );
                    return;
                  }

                  final newBill = <String, dynamic>{
                    'name': billController.text.trim(),
                    'date': DateTime.now(),
                    'items': items
                        .map((item) => Map<String, dynamic>.from(item))
                        .toList(),
                    'members': List<String>.from(members),
                    'subtotal': subtotal,
                    'tax': tax,
                    'service': service,
                    'total': total,
                  };

                  widget.onSave(newBill);

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Tagihan berhasil disimpan!'),
                    ),
                  );
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: navy,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                ),
                child: const Text('Hitung Tagihan'),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget summaryRow(String title, double amount) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(rupiah(amount)),
        ],
      ),
    );
  }
}
