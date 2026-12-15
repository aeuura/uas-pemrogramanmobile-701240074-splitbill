import 'package:flutter/foundation.dart';
import '../models/bill.dart';
import '../models/member.dart';
import '../utils/calculator.dart';

class BillProvider extends ChangeNotifier {
  String title = '';
  final List<Member> members = [];
  final List<OrderItem> items = [];

  bool useTax = false;
  double taxPercent = 10;
  bool useCharge = false;
  bool chargeIsPercent = true;
  double chargeValue = 5;

  void reset() {
    title = '';
    members.clear();
    items.clear();
    useTax = false;
    taxPercent = 10;
    useCharge = false;
    chargeIsPercent = true;
    chargeValue = 5;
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

  int subtotalOf(String memberId) => items
      .where((i) => i.memberId == memberId)
      .fold(0, (sum, i) => sum + i.price);

  List<Share> get shares {
    // Hanya anggota yang punya pesanan yang ikut membayar
    final payers = members.where((m) => subtotalOf(m.id) > 0).toList();
    final subtotals = payers.map((m) => subtotalOf(m.id)).toList();

    final taxes = roundShares([
      for (final s in subtotals) useTax ? s * taxPercent / 100 : 0.0,
    ]);
    final charges = roundShares([
      for (final s in subtotals)
        if (!useCharge)
          0.0
        else if (chargeIsPercent)
          s * chargeValue / 100 // persen: sesuai besar pesanan
        else
          chargeValue * 1 / payers.length, // nominal: dibagi rata
    ]);

    return [
      for (var i = 0; i < payers.length; i++)
        Share(payers[i].name, subtotals[i], taxes[i], charges[i]),
    ];
  }
}
