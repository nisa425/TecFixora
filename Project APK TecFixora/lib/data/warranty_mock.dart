class WarrantyStage {
  const WarrantyStage({
    required this.title,
    required this.sub,
    required this.time,
  });

  final String title;
  final String sub;
  final String time;
}

const List<WarrantyStage> warrantyStages = [
  WarrantyStage(
    title: 'Tiket Klaim Diverifikasi',
    sub: 'Garansi aktif terkonfirmasi dan klaim tercatat.',
    time: 'Tiket diterima',
  ),
  WarrantyStage(
    title: 'Teknisi Berangkat ke Lokasi',
    sub: 'Teknisi mulai mempersiapkan kunjungan.',
    time: 'Teknisi berangkat',
  ),
  WarrantyStage(
    title: 'Teknisi Dalam Perjalanan',
    sub: 'Teknisi sedang menuju alamat pelanggan.',
    time: 'Dalam perjalanan',
  ),
  WarrantyStage(
    title: 'Validasi Unit & Pengecekan',
    sub: 'Teknisi memeriksa perangkat dan keluhan.',
    time: 'Pengecekan berlangsung',
  ),
  WarrantyStage(
    title: 'Perbaikan Ulang Selesai',
    sub: 'Perbaikan garansi selesai tanpa biaya tambahan.',
    time: 'Klaim selesai',
  ),
];
