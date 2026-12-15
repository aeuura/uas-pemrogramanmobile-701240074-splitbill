class Share {
  final String name;
  final int subtotal;
  final int tax;
  final int charge;

  Share(this.name, this.subtotal, this.tax, this.charge);

  int get total => subtotal + tax + charge;
}

// Membulatkan secara berurutan supaya jumlah semua bagian tetap pas
List<int> roundShares(List<double> values) {
  var running = 0.0;
  var given = 0;
  return values.map((value) {
    running += value;
    final part = running.round() - given;
    given += part;
    return part;
  }).toList();
}
