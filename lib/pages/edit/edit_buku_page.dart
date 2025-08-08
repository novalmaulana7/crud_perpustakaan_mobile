import 'package:frontend/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class EditBukuPage extends StatefulWidget {
  final String id_buku;
  final String judul_buku;
  final String id_penerbit;
  final String id_pengarang;
  final int tahun_buku;
  final int jumlah_buku;
  final String tanggal_pengadaan;

  const EditBukuPage({
    Key? key,
    required this.id_buku,
    required this.judul_buku,
    required this.id_penerbit,
    required this.id_pengarang,
    required this.tahun_buku,
    required this.jumlah_buku,
    required this.tanggal_pengadaan,
  }) : super(key: key);

  @override
  State<EditBukuPage> createState() => _EditBukuPageState();
}

class _EditBukuPageState extends State<EditBukuPage> {
  late TextEditingController _controllerIdBuku;
  late TextEditingController _controllerJudulBuku;
  late TextEditingController _controllerIdPenerbit;
  late TextEditingController _controllerIdPengarang;
  late TextEditingController _controllerTahunBuku;
  late TextEditingController _controllerJumlahBuku;
  late TextEditingController _controllerTanggalPengadaan;

  @override
  void initState() {
    super.initState();
    _controllerIdBuku = TextEditingController(text: widget.id_buku);
    _controllerJudulBuku = TextEditingController(text: widget.judul_buku);
    _controllerIdPenerbit = TextEditingController(text: widget.id_penerbit);
    _controllerIdPengarang = TextEditingController(text: widget.id_pengarang);
    _controllerTahunBuku =
        TextEditingController(text: widget.tahun_buku.toString());
    _controllerJumlahBuku =
        TextEditingController(text: widget.jumlah_buku.toString());
    _controllerTanggalPengadaan =
        TextEditingController(text: widget.tanggal_pengadaan);
  }

  void dialog(BuildContext context, String msg) {
    AlertDialog alertDialog = AlertDialog(
      content: Text(
        "Update Data : $msg",
        style: TextStyle(
          color: Colors.blue,
        ),
      ),
      actions: [
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blueAccent,
          ),
          child: Text(
            'OK',
            style: TextStyle(
              color: Colors.white,
            ),
          ),
        ),
      ],
    );

    showDialog(
      context: context,
      builder: (BuildContext context) => alertDialog,
    );
  }

  void editData() async {
    var url = "$baseUrl/buku";
    var uri = Uri.parse(url);

    int tahunBuku = int.tryParse(_controllerTahunBuku.text) ?? 0;
    int jumlahBuku = int.tryParse(_controllerJumlahBuku.text) ?? 0;

    try {
      final response = await http.put(uri, body: {
        "id_buku": _controllerIdBuku.text,
        "judul_buku": _controllerJudulBuku.text,
        "id_penerbit": _controllerIdPenerbit.text,
        "id_pengarang": _controllerIdPengarang.text,
        "tahun_buku": tahunBuku.toString(),
        "jumlah_buku": jumlahBuku.toString(),
        "tanggal_pengadaan": _controllerTanggalPengadaan.text,
      });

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

  void deleteDialog(BuildContext context, String id_buku) {
    AlertDialog alertDialog = AlertDialog(
      content: Text(
        "Apakah kamu yakin ingin menghapus data?",
        style: TextStyle(
          color: Colors.blue,
        ),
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
              child: Text(
                'Batal',
                style: TextStyle(color: Colors.white),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                hapusData(id_buku);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
              ),
              child: Text(
                'Hapus',
                style: TextStyle(color: Colors.white),
              ),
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

  void hapusData(String id_buku) async {
    var url = "$baseUrl/buku/";
    var uri = Uri.parse(url + id_buku);
    try {
      final response = await http.delete(
        uri,
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8'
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
                  child: Text(
                    'OK',
                    style: TextStyle(color: Colors.white),
                  ),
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
            context, 'Gagal menghapus data. Kode: ${response.statusCode}');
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
          child: Icon(
            Icons.arrow_back,
            size: 26,
            color: Colors.white,
          ),
        ),
        title: Text(
          'Edit Data Buku',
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
              controller: _controllerIdBuku,
              decoration: InputDecoration(
                labelText: 'ID Buku',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerJudulBuku,
              decoration: InputDecoration(
                labelText: 'Judul Buku',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerIdPenerbit,
              decoration: InputDecoration(
                labelText: 'ID Penerbit',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerIdPengarang,
              decoration: InputDecoration(
                labelText: 'ID Pengarang',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerTahunBuku,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Tahun Buku',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerJumlahBuku,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Jumlah Buku',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerTanggalPengadaan,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Tanggal Pengadaan',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                editData();
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(
                  MediaQuery.of(context).size.width,
                  60,
                ),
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
                deleteDialog(context, widget.id_buku);
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(
                  MediaQuery.of(context).size.width,
                  60,
                ),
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
