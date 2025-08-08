import 'package:frontend/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class InsertPinjamanPage extends StatefulWidget {
  const InsertPinjamanPage({super.key});

  @override
  State<InsertPinjamanPage> createState() => _InsertPinjamanPageState();
}

class _InsertPinjamanPageState extends State<InsertPinjamanPage> {
  TextEditingController _controllerKodeTransaksi = TextEditingController();
  TextEditingController _controllerIdAnggota = TextEditingController();
  TextEditingController _controllerIdBuku = TextEditingController();
  TextEditingController _controllerJumlahPinjam = TextEditingController();
  TextEditingController _controllerTanggalPinjam = TextEditingController();
  TextEditingController _controllerTanggalKembali = TextEditingController();
  TextEditingController _controllerDenda = TextEditingController();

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
    var url = "$baseUrl/pinjaman";
    var uri = Uri.parse(url);

    int jumlahPinjam = int.tryParse(_controllerJumlahPinjam.text) ?? 0;
    int denda = int.tryParse(_controllerDenda.text) ?? 0;

    try {
      final response = await http.post(uri, body: {
        "kode_transaksi": _controllerKodeTransaksi.text,
        "id_anggota": _controllerIdAnggota.text,
        "id_buku": _controllerIdBuku.text,
        "jumlah_pinjam": jumlahPinjam.toString(),
        "tanggal_pinjam": _controllerTanggalPinjam.text,
        "tanggal_kembali": _controllerTanggalKembali.text,
        "denda": denda.toString(),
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
          'Insert Pinjaman',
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
              controller: _controllerKodeTransaksi,
              decoration: InputDecoration(
                labelText: 'Kode Transaksi',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerIdAnggota,
              decoration: InputDecoration(
                labelText: 'ID Anggota',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
            SizedBox(height: 15),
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
              controller: _controllerJumlahPinjam,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Jumlah Pinjam',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerTanggalPinjam,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Tanggal Pinjam',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerTanggalKembali,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Tanggal Kembali',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerDenda,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Denda',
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
