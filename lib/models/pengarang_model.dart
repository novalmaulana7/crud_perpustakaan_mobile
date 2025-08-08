class PengarangModel {
  final String id_pengarang;
  final String nama_pengarang;
  final String alamat_pengarang;
  final String notlp_pengarang;

  PengarangModel({
    required this.id_pengarang,
    required this.nama_pengarang,
    required this.alamat_pengarang,
    required this.notlp_pengarang,
  });

  factory PengarangModel.fromJson(Map<String, dynamic> json) => PengarangModel(
        id_pengarang: json['id_pengarang'],
        nama_pengarang: json['nama_pengarang'],
        alamat_pengarang: json['alamat_pengarang'],
        notlp_pengarang: json['notlp_pengarang'],
      );

  Map<String, dynamic> toJson() => {
        "id_pengarang": id_pengarang,
        "nama_pengarang": nama_pengarang,
        "alamat_pengarang": alamat_pengarang,
        "notlp_pengarang": notlp_pengarang,
      };
}
