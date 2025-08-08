import 'package:frontend/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class InsertPengarangPage extends StatefulWidget {
  const InsertPengarangPage({super.key});

  @override
  State<InsertPengarangPage> createState() => _InsertPengarangPageState();
}

class _InsertPengarangPageState extends State<InsertPengarangPage> {
  TextEditingController _controllerIdPengarang = TextEditingController();
  TextEditingController _controllerNamaPengarang = TextEditingController();
  TextEditingController _controllerAlamatPengarang = TextEditingController();
  TextEditingController _controllerNotlpPengarang = TextEditingController();

  void dialog(BuildContext context, String msg) {
    AlertDialog alertDialog = AlertDialog(
      content: Text(
        'Tambah Data : $msg',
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
            style: TextStyle(color: Colors.white),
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
    var url = "$baseUrl/pengarang";
    var uri = Uri.parse(url);
    try {
      final response = await http.post(uri, body: {
        "id_pengarang": _controllerIdPengarang.text,
        "nama_pengarang": _controllerNamaPengarang.text,
        "alamat_pengarang": _controllerAlamatPengarang.text,
        "notlp_pengarang": _controllerNotlpPengarang.text,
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
          'Insert Pengarang',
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
              controller: _controllerIdPengarang,
              decoration: InputDecoration(
                labelText: 'ID Pengarang',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerNamaPengarang,
              decoration: InputDecoration(
                labelText: 'Nama Pengarang',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerAlamatPengarang,
              decoration: InputDecoration(
                labelText: 'Alamat Pengarang',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerNotlpPengarang,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'No.Tlp Pengarang',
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
