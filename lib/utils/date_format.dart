// 2026-12-12 -> 12 Desember 2026
String tanggal(DateTime d) {
  const bulan = [
    'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
    'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember',
  ];
  return '${d.day} ${bulan[d.month - 1]} ${d.year}';
}
