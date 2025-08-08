class PinjamanModel {
  final String kode_transaksi;
  final String id_anggota;
  final String id_buku;
  final int jumlah_pinjam;
  final String tanggal_pinjam;
  final String tanggal_kembali;
  int denda;

  PinjamanModel({
    required this.kode_transaksi,
    required this.id_anggota,
    required this.id_buku,
    required this.jumlah_pinjam,
    required this.tanggal_pinjam,
    required this.tanggal_kembali,
    required this.denda,
  });

  factory PinjamanModel.fromJson(Map<String, dynamic> json) => PinjamanModel(
    kode_transaksi: json['kode_transaksi'],
    id_anggota: json['id_anggota'],
    id_buku: json['id_buku'],
    jumlah_pinjam: json['jumlah_pinjam'],
    tanggal_pinjam: json['tanggal_pinjam'],
    tanggal_kembali: json['tanggal_kembali'],
    denda: json['denda'],
  );

  Map<String, dynamic> toJson() => {
    "kode_transaksi": kode_transaksi,
    "id_anggota": id_anggota,
    "id_buku": id_buku,
    "jumlah_pinjam": jumlah_pinjam,
    "tanggal_pinjam": tanggal_pinjam,
    "tanggal_kembali": tanggal_kembali,
    "denda": denda,
  };
}
