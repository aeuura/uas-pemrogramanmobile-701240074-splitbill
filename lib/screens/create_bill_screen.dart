import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../models/bill.dart';
import '../providers/bill_provider.dart';
import '../utils/currency.dart';
import 'result_screen.dart';

class CreateBillScreen extends StatefulWidget {
  const CreateBillScreen({super.key});

  @override
  State<CreateBillScreen> createState() => _CreateBillScreenState();
}

class _CreateBillScreenState extends State<CreateBillScreen> {
  final _billForm = GlobalKey<FormState>();
  final _orderForm = GlobalKey<FormState>();
  final _member = TextEditingController();
  final _itemName = TextEditingController();
  final _price = TextEditingController();
  String? _selected;

  @override
  void dispose() {
    _member.dispose();
    _itemName.dispose();
    _price.dispose();
    super.dispose();
  }

  void _message(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _confirmDelete(String what, VoidCallback onDelete) async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: const Text('Hapus?'),
        content: Text('$what akan dihapus.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialog, false), child: const Text('Batal')),
          FilledButton(onPressed: () => Navigator.pop(dialog, true), child: const Text('Hapus')),
        ],
      ),
    );
    if (yes == true) onDelete();
  }

  void _addMember() {
    final name = _member.text.trim();
    if (name.isEmpty) return _message('Isi nama anggota dulu');
    context.read<BillProvider>().addMember(name);
    _member.clear();
  }

  void _addItem(String? memberId) {
    if (memberId == null) return _message('Tambahkan anggota dulu');
    if (!_orderForm.currentState!.validate()) return;
    context.read<BillProvider>().addItem(OrderItem(
          name: _itemName.text.trim(),
          price: int.parse(_price.text),
          memberId: memberId,
        ));
    _itemName.clear();
    _price.clear();
  }

  void _calculate() {
    FocusScope.of(context).unfocus();
    if (!_billForm.currentState!.validate()) return;
    if (context.read<BillProvider>().items.isEmpty) {
      return _message('Belum ada pesanan');
    }
    Navigator.push(context, MaterialPageRoute(builder: (_) => const ResultScreen()));
  }

  InputDecoration _box(String label) =>
      InputDecoration(labelText: label, border: const OutlineInputBorder());

  Widget _heading(String text) => Padding(
        padding: const EdgeInsets.only(top: 24, bottom: 10),
        child: Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      );

  String? _number(String? value) =>
      (double.tryParse(value ?? '') ?? -1) < 0 ? 'Isi angka yang benar' : null;

  @override
  Widget build(BuildContext context) {
    final bill = context.watch<BillProvider>();
    final members = bill.members;
    final selected = members.any((m) => m.id == _selected)
        ? _selected
        : (members.isEmpty ? null : members.first.id);

    return Scaffold(
      appBar: AppBar(title: Text(bill.isEditing ? 'Ubah Tagihan' : 'Buat Tagihan')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _billForm,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                initialValue: bill.title,
                decoration: _box('Nama Tagihan'),
                onChanged: (v) => bill.title = v,
                validator: (v) => (v ?? '').trim().isEmpty ? 'Nama tagihan wajib diisi' : null,
              ),
              _heading('Anggota'),
              TextField(
                controller: _member,
                onSubmitted: (_) => _addMember(),
                decoration: _box('Nama anggota').copyWith(
                  suffixIcon: IconButton(onPressed: _addMember, icon: const Icon(Icons.add)),
                ),
              ),
              Wrap(
                spacing: 8,
                children: [
                  for (final m in members)
                    InputChip(
                      label: Text(m.name),
                      onDeleted: () => _confirmDelete(
                          '${m.name} beserta pesanannya', () => bill.removeMember(m.id)),
                    ),
                ],
              ),
              _heading('Pesanan'),
              Form(
                key: _orderForm,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextFormField(
                      controller: _itemName,
                      decoration: _box('Nama makanan / minuman'),
                      validator: (v) => (v ?? '').trim().isEmpty ? 'Wajib diisi' : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _price,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: _box('Harga'),
                      validator: (v) => (int.tryParse(v ?? '') ?? 0) <= 0 ? 'Harga harus lebih dari 0' : null,
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      key: ValueKey('$selected-${members.length}'),
                      initialValue: selected,
                      decoration: _box('Dipesan oleh'),
                      items: [
                        for (final m in members)
                          DropdownMenuItem(value: m.id, child: Text(m.name)),
                      ],
                      onChanged: (v) => _selected = v,
                    ),
                    const SizedBox(height: 12),
                    FilledButton.tonal(
                      onPressed: () => _addItem(_selected != null && members.any((m) => m.id == _selected) ? _selected : selected),
                      child: const Text('Tambah Pesanan'),
                    ),
                  ],
                ),
              ),
              for (final item in bill.items)
                ListTile(
                  title: Text(item.name),
                  subtitle: Text('${members.firstWhere((m) => m.id == item.memberId).name}, ${rupiah(item.price)}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => _confirmDelete(item.name, () => bill.removeItem(item)),
                  ),
                ),
              _heading('Biaya Tambahan (Opsional)'),
              SwitchListTile(
                title: const Text('Pajak'),
                value: bill.useTax,
                onChanged: (v) => bill.update(() => bill.useTax = v),
              ),
              if (bill.useTax)
                TextFormField(
                  initialValue: bill.taxPercent.toStringAsFixed(0),
                  keyboardType: TextInputType.number,
                  decoration: _box('Pajak (%)'),
                  validator: _number,
                  onChanged: (v) => bill.taxPercent = double.tryParse(v) ?? 0,
                ),
              SwitchListTile(
                title: const Text('Charge / Service'),
                value: bill.useCharge,
                onChanged: (v) => bill.update(() => bill.useCharge = v),
              ),
              if (bill.useCharge) ...[
                SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(value: true, label: Text('Persen')),
                    ButtonSegment(value: false, label: Text('Nominal')),
                  ],
                  selected: {bill.chargeIsPercent},
                  onSelectionChanged: (v) => bill.update(() {
                    bill.chargeIsPercent = v.first;
                    bill.chargeValue = v.first ? 5 : 0;
                  }),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  key: ValueKey(bill.chargeIsPercent),
                  initialValue: bill.chargeValue.toStringAsFixed(0),
                  keyboardType: TextInputType.number,
                  decoration: _box(bill.chargeIsPercent ? 'Charge (%)' : 'Charge (Rp, tanpa titik)'),
                  validator: _number,
                  onChanged: (v) => bill.chargeValue = double.tryParse(v) ?? 0,
                ),
              ],
              const SizedBox(height: 24),
              FilledButton(onPressed: _calculate, child: const Text('Hitung Tagihan')),
            ],
          ),
        ),
      ),
    );
  }
}
