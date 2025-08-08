class AnggotaModel {
  final String id_anggota;
  final String nama_anggota;
  final String alamat_anggota;
  final String notlp_anggota;

  AnggotaModel({
    required this.id_anggota,
    required this.nama_anggota,
    required this.alamat_anggota,
    required this.notlp_anggota,
  });

  factory AnggotaModel.fromJson(Map<String, dynamic> json) => AnggotaModel(
    id_anggota: json['id_anggota'],
    nama_anggota: json['nama_anggota'],
    alamat_anggota: json['alamat_anggota'],
    notlp_anggota: json['notlp_anggota'],
  );

  Map<String, dynamic> toJson() => {
    "id_anggota": id_anggota,
    "nama_anggota": nama_anggota,
    "alamat_anggota": alamat_anggota,
    "notlp_anggota": notlp_anggota,
  };
}
