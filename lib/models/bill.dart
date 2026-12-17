import '../utils/calculator.dart';
import 'member.dart';

class OrderItem {
  final String name;
  final int price;
  final String memberId;

  OrderItem({required this.name, required this.price, required this.memberId});

  Map<String, dynamic> toMap() =>
      {'name': name, 'price': price, 'memberId': memberId};

  factory OrderItem.fromMap(Map<String, dynamic> map) => OrderItem(
        name: map['name'],
        price: map['price'],
        memberId: map['memberId'],
      );
}

class Bill {
  final String id;
  String title;
  DateTime date;
  List<Member> members;
  List<OrderItem> items;
  bool useTax;
  double taxPercent;
  bool useCharge;
  bool chargeIsPercent;
  double chargeValue;
  bool paid;

  Bill({
    required this.id,
    required this.title,
    required this.date,
    required this.members,
    required this.items,
    this.useTax = false,
    this.taxPercent = 0,
    this.useCharge = false,
    this.chargeIsPercent = true,
    this.chargeValue = 0,
    this.paid = false,
  });

  int subtotalOf(String memberId) => items
      .where((i) => i.memberId == memberId)
      .fold(0, (sum, i) => sum + i.price);

  // Bagian tiap orang, sudah termasuk pajak dan charge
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
          chargeValue / payers.length, // nominal: dibagi rata
    ]);

    return [
      for (var i = 0; i < payers.length; i++)
        Share(payers[i].name, subtotals[i], taxes[i], charges[i]),
    ];
  }

  int get total => shares.fold(0, (sum, s) => sum + s.total);

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'date': date.toIso8601String(),
        'members': members.map((m) => m.toMap()).toList(),
        'items': items.map((i) => i.toMap()).toList(),
        'useTax': useTax,
        'taxPercent': taxPercent,
        'useCharge': useCharge,
        'chargeIsPercent': chargeIsPercent,
        'chargeValue': chargeValue,
        'paid': paid,
      };

  factory Bill.fromMap(Map<String, dynamic> map) => Bill(
        id: map['id'],
        title: map['title'],
        date: DateTime.parse(map['date']),
        members: (map['members'] as List)
            .map((e) => Member.fromMap(Map<String, dynamic>.from(e)))
            .toList(),
        items: (map['items'] as List)
            .map((e) => OrderItem.fromMap(Map<String, dynamic>.from(e)))
            .toList(),
        useTax: map['useTax'],
        taxPercent: (map['taxPercent'] as num).toDouble(),
        useCharge: map['useCharge'],
        chargeIsPercent: map['chargeIsPercent'],
        chargeValue: (map['chargeValue'] as num).toDouble(),
        paid: map['paid'],
      );
}
