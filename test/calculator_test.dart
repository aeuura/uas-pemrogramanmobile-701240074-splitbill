import 'package:flutter_test/flutter_test.dart';
import 'package:splitbill/models/bill.dart';
import 'package:splitbill/models/member.dart';

Bill _bill({bool tax = false, bool charge = false, bool percent = true, double chargeValue = 0}) {
  return Bill(
    id: '1',
    title: 'Tes',
    date: DateTime(2026, 12, 15),
    members: [
      Member(id: 'a', name: 'A'),
      Member(id: 'b', name: 'B'),
      Member(id: 'c', name: 'C'),
    ],
    items: [
      OrderItem(name: 'x', price: 20000, memberId: 'a'),
      OrderItem(name: 'y', price: 25000, memberId: 'b'),
      OrderItem(name: 'z', price: 27000, memberId: 'c'),
    ],
    useTax: tax,
    taxPercent: 10,
    useCharge: charge,
    chargeIsPercent: percent,
    chargeValue: chargeValue,
  );
}

void main() {
  test('tanpa pajak dan charge', () {
    expect(_bill().total, 72000);
  });

  test('pajak 10% dan charge 5% dibagi sesuai pesanan', () {
    final bill = _bill(tax: true, charge: true, chargeValue: 5);
    expect(bill.shares[0].total, 23000);
    expect(bill.shares[1].total, 28750);
    expect(bill.shares[2].total, 31050);
    expect(bill.total, 82800);
  });

  test('charge nominal dibagi rata dan totalnya tetap pas', () {
    final bill = _bill(charge: true, percent: false, chargeValue: 10000);
    expect(bill.total, 82000);
  });
}