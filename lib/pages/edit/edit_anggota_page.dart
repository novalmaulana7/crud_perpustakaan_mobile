import 'package:frontend/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class EditAnggotaPage extends StatefulWidget {
  final String id_anggota;
  final String nama_anggota;
  final String alamat_anggota;
  final String notlp_anggota;

  const EditAnggotaPage({
    Key? key,
    required this.id_anggota,
    required this.nama_anggota,
    required this.alamat_anggota,
    required this.notlp_anggota,
  }) : super(key: key);
  @override
  State<EditAnggotaPage> createState() => _EditAnggotaPageState();
}

class _EditAnggotaPageState extends State<EditAnggotaPage> {
  late TextEditingController _controllerIdAnggota;
  late TextEditingController _controllerNamaAnggota;
  late TextEditingController _controllerAlamatAnggota;
  late TextEditingController _controllerNotlpAnggota;

  @override
  void initState() {
    super.initState();
    _controllerIdAnggota = TextEditingController(text: widget.id_anggota);
    _controllerNamaAnggota = TextEditingController(text: widget.nama_anggota);
    _controllerAlamatAnggota = TextEditingController(
      text: widget.alamat_anggota,
    );
    _controllerNotlpAnggota = TextEditingController(text: widget.notlp_anggota);
  }

  void updateDialog(BuildContext context, String msg) {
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

  void updateData() async {
    var url = "$baseUrl/anggota";
    var uri = Uri.parse(url);
    try {
      final response = await http.put(
        uri,
        body: {
          "id_anggota": _controllerIdAnggota.text,
          "nama_anggota": _controllerNamaAnggota.text,
          "alamat_anggota": _controllerAlamatAnggota.text,
          "notlp_anggota": _controllerNotlpAnggota.text,
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        var message = data['message'];
        debugPrint('Success: $message');
        updateDialog(context, "Berhasil Memperbarui Data");
      } else {
        debugPrint('==== ERROR RESPONSE ====');
        debugPrint('Status Code : ${response.statusCode}');
        debugPrint('Response Body : ${response.body}');
        debugPrint('========================');
        updateDialog(
          context,
          'Gagal memperbarui data. Kode: ${response.statusCode}',
        );
      }
    } catch (e) {
      debugPrint('Exception occurred: $e');
      updateDialog(context, 'Terjadi kesalahan jaringan. Silakan coba lagi.');
    }
  }

  void deleteDialog(BuildContext context, String id_anggota) {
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
                hapusData(id_anggota);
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

  void hapusData(String id_anggota) async {
    var url = "$baseUrl/anggota/";
    var uri = Uri.parse(url + id_anggota);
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
          'Edit Data Anggota',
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
              controller: _controllerNamaAnggota,
              decoration: InputDecoration(
                labelText: 'Nama Anggota',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerAlamatAnggota,
              decoration: InputDecoration(
                labelText: 'Alamat Anggota',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerNotlpAnggota,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'No.Tlp Anggota',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                updateData();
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
                deleteDialog(context, widget.id_anggota);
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
