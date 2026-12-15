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
