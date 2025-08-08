class RakModel {
  final String kode_rak;
  final String lokasi;

  RakModel({required this.kode_rak, required this.lokasi});

  factory RakModel.fromJson(Map<String, dynamic> json) =>
      RakModel(kode_rak: json['kode_rak'], lokasi: json['lokasi']);

  Map<String, dynamic> toJson() => {"kode_rak": kode_rak, "lokasi": lokasi};
}
