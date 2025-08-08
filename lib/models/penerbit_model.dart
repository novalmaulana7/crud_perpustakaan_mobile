class PenerbitModel {
  final String id_penerbit;
  final String nama_penerbit;
  final String alamat_penerbit;
  final String notlp_penerbit;

  PenerbitModel({
    required this.id_penerbit,
    required this.nama_penerbit,
    required this.alamat_penerbit,
    required this.notlp_penerbit,
  });

  factory PenerbitModel.formJson(Map<String, dynamic> json) => PenerbitModel(
        id_penerbit: json['id_penerbit'],
        nama_penerbit: json['nama_penerbit'],
        alamat_penerbit: json['alamat_penerbit'],
        notlp_penerbit: json['notlp_penerbit'],
      );

  Map<String, dynamic> toJson() => {
        "id_penerbit": id_penerbit,
        "nama_penerbit": nama_penerbit,
        "alamat_penerbit": alamat_penerbit,
        "notlp_penerbit": notlp_penerbit,
      };
}
