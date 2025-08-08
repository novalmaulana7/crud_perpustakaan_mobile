import 'package:frontend/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class EditPinjamanPage extends StatefulWidget {
  final String kode_transaksi;
  final String id_anggota;
  final String id_buku;
  final int jumlah_pinjam;
  final String tanggal_pinjam;
  final String tanggal_kembali;
  final int denda;

  const EditPinjamanPage({
    Key? key,
    required this.kode_transaksi,
    required this.id_anggota,
    required this.id_buku,
    required this.jumlah_pinjam,
    required this.tanggal_pinjam,
    required this.tanggal_kembali,
    required this.denda,
  }) : super(key: key);

  @override
  State<EditPinjamanPage> createState() => _EditPinjamanPageState();
}

class _EditPinjamanPageState extends State<EditPinjamanPage> {
  late TextEditingController _controllerKodeTransaksi;
  late TextEditingController _controllerIdAnggota;
  late TextEditingController _controllerIdBuku;
  late TextEditingController _controllerJumlahPinjam;
  late TextEditingController _controllerTanggalPinjam;
  late TextEditingController _controllerTanggalKembali;
  late TextEditingController _controllerDenda;

  @override
  void initState() {
    super.initState();
    _controllerKodeTransaksi = TextEditingController(
      text: widget.kode_transaksi,
    );
    _controllerIdAnggota = TextEditingController(text: widget.id_anggota);
    _controllerIdBuku = TextEditingController(text: widget.id_buku);
    _controllerJumlahPinjam = TextEditingController(
      text: widget.jumlah_pinjam.toString(),
    );
    _controllerTanggalPinjam = TextEditingController(
      text: widget.tanggal_pinjam,
    );
    _controllerTanggalKembali = TextEditingController(
      text: widget.tanggal_kembali,
    );
    _controllerDenda = TextEditingController(text: widget.denda.toString());
  }

  void dialog(BuildContext context, String msg) {
    AlertDialog alertDialog = AlertDialog(
      content: Text("Update Data : $msg", style: TextStyle(color: Colors.blue)),
      actions: [
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
          child: Text('OK', style: TextStyle(color: Colors.white)),
        ),
      ],
    );

    showDialog(
      context: context,
      builder: (BuildContext context) => alertDialog,
    );
  }

  void editData() async {
    var url = "$baseUrl/pinjaman";
    var uri = Uri.parse(url);

    int jumlahPinjam = int.tryParse(_controllerJumlahPinjam.text) ?? 0;
    int denda = int.tryParse(_controllerDenda.text) ?? 0;

    try {
      final response = await http.put(
        uri,
        body: {
          "kode_transaksi": _controllerKodeTransaksi.text,
          "id_anggota": _controllerIdAnggota.text,
          "id_buku": _controllerIdBuku.text,
          "jumlah_pinjam": jumlahPinjam.toString(),
          "tanggal_pinjam": _controllerTanggalPinjam.text,
          "tanggal_kembali": _controllerTanggalKembali.text,
          "denda": denda.toString(),
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        var message = data['message'];
        debugPrint('Success: $message');
        dialog(context, "Berhasil Memperbarui Data");
      } else {
        debugPrint('==== ERROR RESPONSE ====');
        debugPrint('Status Code : ${response.statusCode}');
        debugPrint('Response Body : ${response.body}');
        debugPrint('========================');
        dialog(context, 'Gagal memperbarui data. Kode: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('Exception occurred: $e');
      dialog(context, 'Terjadi kesalahan jaringan. Silakan coba lagi.');
    }
  }

  void deleteDialog(BuildContext context, String kode_transaksi) {
    AlertDialog alertDialog = AlertDialog(
      content: Text(
        "Apakah kamu yakin ingin menghapus data?",
        style: TextStyle(color: Colors.blue),
      ),
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
              ),
              child: Text('Batal', style: TextStyle(color: Colors.white)),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                hapusData(kode_transaksi);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
              ),
              child: Text('Hapus', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ],
    );

    showDialog(
      context: context,
      builder: (BuildContext context) => alertDialog,
    );
  }

  void hapusData(String kode_transaksi) async {
    var url = "$baseUrl/pinjaman/";
    var uri = Uri.parse(url + kode_transaksi);
    try {
      final response = await http.delete(
        uri,
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        var message = data['message'];
        debugPrint('Success: $message');
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              content: Text(
                "Data berhasil dihapus",
                style: TextStyle(color: Colors.blue),
              ),
              actions: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                  ),
                  child: Text('OK', style: TextStyle(color: Colors.white)),
                ),
              ],
            );
          },
        );
      } else {
        debugPrint('==== ERROR RESPONSE ====');
        debugPrint('Status Code : ${response.statusCode}');
        debugPrint('Response Body : ${response.body}');
        debugPrint('========================');
        deleteDialog(
          context,
          'Gagal menghapus data. Kode: ${response.statusCode}',
        );
      }
    } catch (e) {
      debugPrint('Exception occurred: $e');
      deleteDialog(context, 'Terjadi kesalahan jaringan. Silakan coba lagi.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: GestureDetector(
          onTap: () {
            Navigator.of(context).pop();
          },
          child: Icon(Icons.arrow_back, size: 26, color: Colors.white),
        ),
        title: Text(
          'Edit Data Pinjaman',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(15),
        child: Column(
          children: [
            TextFormField(
              enabled: false,
              enableInteractiveSelection: false,
              controller: _controllerKodeTransaksi,
              decoration: InputDecoration(
                labelText: 'Kode Transaksi',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerIdAnggota,
              decoration: InputDecoration(
                labelText: 'ID Anggota',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerIdBuku,
              decoration: InputDecoration(
                labelText: 'ID Buku',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerJumlahPinjam,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Jumlah Pinjam',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerTanggalPinjam,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Tanggal Pinjam',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerTanggalKembali,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Tanggal Kembali',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerDenda,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Denda',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                editData();
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(MediaQuery.of(context).size.width, 60),
                backgroundColor: Colors.blueAccent,
              ),
              child: Text(
                'Update',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                deleteDialog(context, widget.kode_transaksi);
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(MediaQuery.of(context).size.width, 60),
                backgroundColor: Colors.redAccent,
              ),
              child: Text(
                'Hapus',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
