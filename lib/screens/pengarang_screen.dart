import 'package:frontend/constants/constant.dart';
import 'package:frontend/pages/insert/insert_pengarang_page.dart';
import 'package:frontend/pages/edit/edit_pengarang_page.dart';
import 'package:flutter/material.dart';
import 'package:frontend/models/pengarang_model.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class PengarangScreen extends StatefulWidget {
  const PengarangScreen({super.key});

  @override
  State<PengarangScreen> createState() => _PengarangScreenState();
}

class _PengarangScreenState extends State<PengarangScreen> {
  bool loading = true;
  List<PengarangModel> _listPengarang = [];
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _fetchDataPengarang();
  }

  Future<void> _fetchDataPengarang() async {
    String url = "$baseUrl/pengarang";
    final uri = Uri.parse(url);
    try {
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        setState(() {
          loading = true;
          errorMessage = null;
        });

        final data = jsonDecode(response.body);
        setState(() {
          _listPengarang = (data['data'] as List)
              .map((i) => PengarangModel.fromJson(i as Map<String, dynamic>))
              .toList();
          loading = false;
        });
      } else {
        setState(() {
          loading = false;
          errorMessage = 'Failed to load data';
        });
      }
    } catch (e) {
      setState(() {
        loading = false;
        errorMessage = 'Error: $e';
      });
    }
  }

  void refreshData() {
    setState(() {
      loading = true;
    });
    _fetchDataPengarang();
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
          'Tabel Pengarang',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 15),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(Icons.refresh, color: Colors.white),
                  onPressed: refreshData,
                ),
                SizedBox(width: 10),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => InsertPengarangPage(),
                      ),
                    );
                  },
                  child: Container(
                    height: 35,
                    width: 35,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Icon(
                      Icons.add,
                      color: Colors.redAccent,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: loading
          ? Center(
              child: CircularProgressIndicator(),
            )
          : Padding(
              padding: EdgeInsets.all(15),
              child: FittedBox(
                child: DataTable(
                  columns: [
                    DataColumn(
                        label: Text('ID Pengarang',
                            style: TextStyle(color: Colors.black))),
                    DataColumn(
                        label: Text('Nama Pengarang',
                            style: TextStyle(color: Colors.black))),
                    DataColumn(
                        label: Text('Alamat Pengarang',
                            style: TextStyle(color: Colors.black))),
                    DataColumn(
                        label: Text('No.Tlp Pengarang',
                            style: TextStyle(color: Colors.black))),
                    DataColumn(
                        label: Text('Aksi',
                            style: TextStyle(color: Colors.black))),
                  ],
                  rows: _listPengarang.map(
                    (pengarang) {
                      return DataRow(
                        cells: [
                          DataCell(Text(pengarang.id_pengarang,
                              style: TextStyle(color: Colors.black))),
                          DataCell(Text(pengarang.nama_pengarang,
                              style: TextStyle(color: Colors.black))),
                          DataCell(Text(pengarang.alamat_pengarang,
                              style: TextStyle(color: Colors.black))),
                          DataCell(Text(pengarang.notlp_pengarang,
                              style: TextStyle(color: Colors.black))),
                          DataCell(
                            Row(
                              children: [
                                IconButton(
                                  icon: Icon(Icons.edit, color: Colors.blue),
                                  onPressed: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (context) => EditPengarangPage(
                                          id_pengarang: pengarang.id_pengarang,
                                          nama_pengarang:
                                              pengarang.nama_pengarang,
                                          alamat_pengarang:
                                              pengarang.alamat_pengarang,
                                          notlp_pengarang:
                                              pengarang.notlp_pengarang,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ).toList(),
                ),
              ),
            ),
    );
  }
}
