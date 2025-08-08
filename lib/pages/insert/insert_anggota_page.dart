import 'package:frontend/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class InsertAnggotaPage extends StatefulWidget {
  const InsertAnggotaPage({super.key});

  @override
  State<InsertAnggotaPage> createState() => _InsertAnggotaPageState();
}

class _InsertAnggotaPageState extends State<InsertAnggotaPage> {
  TextEditingController _controllerIdAnggota = TextEditingController();
  TextEditingController _controllerNamaAnggota = TextEditingController();
  TextEditingController _controllerAlamatAnggota = TextEditingController();
  TextEditingController _controllerNotlpAnggota = TextEditingController();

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
    var url = "$baseUrl/anggota";
    var uri = Uri.parse(url);
    try {
      final response = await http.post(uri, body: {
        "id_anggota": _controllerIdAnggota.text,
        "nama_anggota": _controllerNamaAnggota.text,
        "alamat_anggota": _controllerAlamatAnggota.text,
        "notlp_anggota": _controllerNotlpAnggota.text,
      });

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        var message = data['message'];
        debugPrint('Success: $message');
        dialog(context, "Berhasil Menambahkan Data");
      } else if (_controllerIdAnggota.text.isEmpty) {
        dialog(context, 'Error : ID tidak boleh kosong');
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
          'Insert Anggota',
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
              controller: _controllerIdAnggota,
              decoration: InputDecoration(
                labelText: 'ID Anggota',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerNamaAnggota,
              decoration: InputDecoration(
                labelText: 'Nama Anggota',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerAlamatAnggota,
              decoration: InputDecoration(
                labelText: 'Alamat Anggota',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerNotlpAnggota,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'No.Tlp Anggota',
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
