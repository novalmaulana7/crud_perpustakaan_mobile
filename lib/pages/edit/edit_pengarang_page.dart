import 'package:frontend/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class EditPengarangPage extends StatefulWidget {
  final String id_pengarang;
  final String nama_pengarang;
  final String alamat_pengarang;
  final String notlp_pengarang;

  const EditPengarangPage({
    Key? key,
    required this.id_pengarang,
    required this.nama_pengarang,
    required this.alamat_pengarang,
    required this.notlp_pengarang,
  }) : super(key: key);

  @override
  State<EditPengarangPage> createState() => _EditPengarangPageState();
}

class _EditPengarangPageState extends State<EditPengarangPage> {
  late TextEditingController _controllerIdPengarang;
  late TextEditingController _controllerNamaPengarang;
  late TextEditingController _controllerAlamatPengarang;
  late TextEditingController _controllerNotlpPengarang;

  @override
  void initState() {
    super.initState();
    _controllerIdPengarang = TextEditingController(text: widget.id_pengarang);
    _controllerNamaPengarang = TextEditingController(
      text: widget.nama_pengarang,
    );
    _controllerAlamatPengarang = TextEditingController(
      text: widget.alamat_pengarang,
    );
    _controllerNotlpPengarang = TextEditingController(
      text: widget.notlp_pengarang,
    );
  }

  void dialog(BuildContext context, String msg) {
    AlertDialog alertDialog = AlertDialog(
      content: Text('Update Data : $msg', style: TextStyle(color: Colors.blue)),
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
    var url = "$baseUrl/pengarang";
    var uri = Uri.parse(url);
    try {
      final response = await http.put(
        uri,
        body: {
          "id_pengarang": _controllerIdPengarang.text,
          "nama_pengarang": _controllerNamaPengarang.text,
          "alamat_pengarang": _controllerAlamatPengarang.text,
          "notlp_pengarang": _controllerNotlpPengarang.text,
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        var message = data['message'];
        debugPrint('Success: $message');
        debugPrint('Response Body JSON: ${response.body}');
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

  void deleteDialog(BuildContext context, String id_pengarang) {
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
                hapusData(id_pengarang);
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

  void hapusData(String id_pengarang) async {
    var url = "$baseUrl/pengarang/";
    var uri = Uri.parse(url + id_pengarang);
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
          'Edit Data Pengarang',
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
              controller: _controllerIdPengarang,
              decoration: InputDecoration(
                labelText: 'ID Pengarang',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerNamaPengarang,
              decoration: InputDecoration(
                labelText: 'Nama Pengarang',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerAlamatPengarang,
              decoration: InputDecoration(
                labelText: 'Alamat Pengarang',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerNotlpPengarang,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'No.Tlp Pengarang',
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
                deleteDialog(context, widget.id_pengarang);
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
