class RegbukuModel {
  final String no_reg;
  final String id_buku;
  final String kode_rak;

  RegbukuModel({
    required this.no_reg,
    required this.id_buku,
    required this.kode_rak,
  });

  factory RegbukuModel.fromJson(Map<String, dynamic> json) => RegbukuModel(
    no_reg: json['no_reg'],
    id_buku: json['id_buku'],
    kode_rak: json['kode_rak'],
  );

  Map<String, dynamic> toJson() => {
    "no_reg": no_reg,
    "id_buku": id_buku,
    "kode_rak": kode_rak,
  };
}
