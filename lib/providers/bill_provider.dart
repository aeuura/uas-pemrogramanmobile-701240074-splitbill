import 'package:flutter/foundation.dart';
import '../models/bill.dart';
import '../models/member.dart';
import '../services/database_service.dart';
import '../utils/calculator.dart';

class BillProvider extends ChangeNotifier {
  final _db = DatabaseService.instance;

  // Tagihan yang sudah disimpan (dimuat dari SQLite)
  final List<Bill> bills = [];
  bool isLoading = true;
  String? error;

  // Draft tagihan yang sedang diisi
  String title = '';
  final List<Member> members = [];
  final List<OrderItem> items = [];
  bool useTax = false;
  double taxPercent = 10;
  bool useCharge = false;
  bool chargeIsPercent = true;
  double chargeValue = 5;

  // Terisi kalau sedang mengubah tagihan yang sudah ada
  String? editingId;
  DateTime? editingDate;
  bool editingPaid = false;

  Future<void> loadBills() async {
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      final data = await _db.getBills();
      bills
        ..clear()
        ..addAll(data);
    } catch (e) {
      error = 'Gagal memuat data tagihan.';
    }
    isLoading = false;
    notifyListeners();
  }

  Future<void> _persist(Future<void> Function() action) async {
    try {
      await action();
    } catch (e) {
      error = 'Gagal menyimpan data.';
      notifyListeners();
    }
  }

  bool get isEditing => editingId != null;
  List<Bill> get unpaidBills => bills.where((b) => !b.paid).toList();
  List<Bill> get paidBills => bills.where((b) => b.paid).toList();

  void reset() {
    title = '';
    members.clear();
    items.clear();
    useTax = false;
    taxPercent = 10;
    useCharge = false;
    chargeIsPercent = true;
    chargeValue = 5;
    editingId = null;
    editingDate = null;
    editingPaid = false;
    notifyListeners();
  }

  void addMember(String name) {
    final id = DateTime.now().microsecondsSinceEpoch.toString();
    members.add(Member(id: id, name: name));
    notifyListeners();
  }

  void removeMember(String id) {
    members.removeWhere((m) => m.id == id);
    items.removeWhere((i) => i.memberId == id);
    notifyListeners();
  }

  void addItem(OrderItem item) {
    items.add(item);
    notifyListeners();
  }

  void removeItem(OrderItem item) {
    items.remove(item);
    notifyListeners();
  }

  void update(VoidCallback change) {
    change();
    notifyListeners();
  }

  Bill _draftBill() => Bill(
        id: editingId ?? DateTime.now().microsecondsSinceEpoch.toString(),
        title: title.trim(),
        date: editingDate ?? DateTime.now(),
        members: List.of(members),
        items: List.of(items),
        useTax: useTax,
        taxPercent: taxPercent,
        useCharge: useCharge,
        chargeIsPercent: chargeIsPercent,
        chargeValue: chargeValue,
        paid: editingPaid,
      );

  List<Share> get shares => _draftBill().shares;

  // Simpan tagihan baru, atau timpa tagihan lama kalau sedang mengubah
  void saveDraft() {
    final bill = _draftBill();
    final index = bills.indexWhere((b) => b.id == bill.id);
    if (index >= 0) {
      bills[index] = bill;
    } else {
      bills.insert(0, bill);
    }
    _persist(() => _db.save(bill));
    reset();
  }

  // Salin tagihan yang tersimpan ke draft supaya bisa diubah
  void loadForEdit(Bill bill) {
    title = bill.title;
    members
      ..clear()
      ..addAll(bill.members);
    items
      ..clear()
      ..addAll(bill.items);
    useTax = bill.useTax;
    taxPercent = bill.taxPercent;
    useCharge = bill.useCharge;
    chargeIsPercent = bill.chargeIsPercent;
    chargeValue = bill.chargeValue;
    editingId = bill.id;
    editingDate = bill.date;
    editingPaid = bill.paid;
    notifyListeners();
  }

  void deleteBill(String id) {
    bills.removeWhere((b) => b.id == id);
    _persist(() => _db.delete(id));
    notifyListeners();
  }

  void togglePaid(String id) {
    final index = bills.indexWhere((b) => b.id == id);
    if (index >= 0) {
      bills[index].paid = !bills[index].paid;
      final paid = bills[index].paid;
      _persist(() => _db.setPaid(id, paid));
      notifyListeners();
    }
  }
}
