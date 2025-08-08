import 'package:frontend/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class EditPenerbitPage extends StatefulWidget {
  final String id_penerbit;
  final String nama_penerbit;
  final String alamat_penerbit;
  final String notlp_penerbit;

  const EditPenerbitPage({
    Key? key,
    required this.id_penerbit,
    required this.nama_penerbit,
    required this.alamat_penerbit,
    required this.notlp_penerbit,
  }) : super(key: key);

  @override
  State<EditPenerbitPage> createState() => _EditPenerbitPageState();
}

class _EditPenerbitPageState extends State<EditPenerbitPage> {
  late TextEditingController _controllerIdPenerbit;
  late TextEditingController _controllerNamaPenerbit;
  late TextEditingController _controllerAlamatPenerbit;
  late TextEditingController _controllerNotlpPenerbit;

  @override
  void initState() {
    super.initState();
    _controllerIdPenerbit = TextEditingController(text: widget.id_penerbit);
    _controllerNamaPenerbit = TextEditingController(text: widget.nama_penerbit);
    _controllerAlamatPenerbit = TextEditingController(
      text: widget.alamat_penerbit,
    );
    _controllerNotlpPenerbit = TextEditingController(
      text: widget.notlp_penerbit,
    );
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
    var url = "$baseUrl/penerbit";
    var uri = Uri.parse(url);
    try {
      final response = await http.put(
        uri,
        body: {
          "id_penerbit": _controllerIdPenerbit.text,
          "nama_penerbit": _controllerNamaPenerbit.text,
          "alamat_penerbit": _controllerAlamatPenerbit.text,
          "notlp_penerbit": _controllerNotlpPenerbit.text,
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

  void deleteDialog(BuildContext context, String id_penerbit) {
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
                hapusData(id_penerbit);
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

  void hapusData(String id_penerbit) async {
    var url = "$baseUrl/penerbit/";
    var uri = Uri.parse(url + id_penerbit);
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
          'Edit Data Penerbit',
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
              controller: _controllerIdPenerbit,
              decoration: InputDecoration(
                labelText: 'ID Penerbit',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerNamaPenerbit,
              decoration: InputDecoration(
                labelText: 'Nama Penerbit',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerAlamatPenerbit,
              decoration: InputDecoration(
                labelText: 'Alamat Penerbit',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _controllerNotlpPenerbit,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'No.Tlp Penerbit',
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
                deleteDialog(context, widget.id_penerbit);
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
