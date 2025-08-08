import 'dart:convert';
import 'package:frontend/constants/constant.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';

class InsertBukuPage extends StatefulWidget {
  const InsertBukuPage({super.key});

  @override
  State<InsertBukuPage> createState() => _InsertBukuPageState();
}

class _InsertBukuPageState extends State<InsertBukuPage> {
  TextEditingController _controllerIdBuku = TextEditingController();
  TextEditingController _controllerJudulBuku = TextEditingController();
  TextEditingController _controllerIdPenerbit = TextEditingController();
  TextEditingController _controllerIdPengarang = TextEditingController();
  TextEditingController _controllerTahunBuku = TextEditingController();
  TextEditingController _controllerJumlahBuku = TextEditingController();
  TextEditingController _controllerTanggalPengadaan = TextEditingController();

  void dialog(BuildContext context, String msg) {
    AlertDialog alertDialog = AlertDialog(
      content: Text(
        "Tambah Data : $msg",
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

  void addData() async {
    var url = "$baseUrl/buku";
    var uri = Uri.parse(url);

    int tahunBuku = int.tryParse(_controllerTahunBuku.text) ?? 0;
    int jumlahBuku = int.tryParse(_controllerJumlahBuku.text) ?? 0;

    try {
      final response = await http.post(uri, body: {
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
        dialog(context, "Berhasil Menambahkan Data");
      } else {
        debugPrint('==== ERROR RESPONSE ====');
        debugPrint('Status Code : ${response.statusCode}');
        debugPrint('Response Body : ${response.body}');
        debugPrint('========================');
        dialog(context, 'Gagal menambahkan data. Kode: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('Exception occurred: $e');
      dialog(context, 'Terjadi kesalahan jaringan. Silakan coba lagi.');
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
          'Insert Buku',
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
                addData();
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(
                  MediaQuery.of(context).size.width,
                  60,
                ),
                backgroundColor: Colors.blueAccent,
              ),
              child: Text(
                'Tambah',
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
