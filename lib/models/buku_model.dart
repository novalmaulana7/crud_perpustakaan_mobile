class BukuModel {
  final String id_buku;
  final String judul_buku;
  final String id_penerbit;
  final String id_pengarang;
  final int tahun_buku;
  final int jumlah_buku;
  final String tanggal_pengadaan;

  BukuModel({
    required this.id_buku,
    required this.judul_buku,
    required this.id_penerbit,
    required this.id_pengarang,
    required this.tahun_buku,
    required this.jumlah_buku,
    required this.tanggal_pengadaan,
  });

  factory BukuModel.fromJson(Map<String, dynamic> json) => BukuModel(
        id_buku: json['id_buku'],
        judul_buku: json['judul_buku'],
        id_penerbit: json['id_penerbit'],
        id_pengarang: json['id_pengarang'],
        tahun_buku: json['tahun_buku'],
        jumlah_buku: json['jumlah_buku'],
        tanggal_pengadaan: json['tanggal_pengadaan'],
      );

  Map<String, dynamic> toJson() => {
        "id_buku": id_buku,
        "judul_buku": judul_buku,
        "id_penerbit": id_penerbit,
        "id_pengarang": id_pengarang,
        "tahun_buku": tahun_buku,
        "jumlah_buku": jumlah_buku,
        "tanggal_pengadaan": tanggal_pengadaan,
      };
}
