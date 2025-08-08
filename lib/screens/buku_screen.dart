import 'package:frontend/constants/constant.dart';
import 'package:frontend/models/buku_model.dart';
import 'package:frontend/pages/insert/insert_buku_page.dart';
import 'package:frontend/pages/edit/edit_buku_page.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class BukuScreen extends StatefulWidget {
  const BukuScreen({super.key});

  @override
  State<BukuScreen> createState() => _BukuScreenState();
}

class _BukuScreenState extends State<BukuScreen> {
  bool loading = true;
  List<BukuModel> _listBuku = [];
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _fetchDataBuku();
  }

  Future<void> _fetchDataBuku() async {
    String url = "$baseUrl/buku";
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
          _listBuku = (data['data'] as List)
              .map((i) => BukuModel.fromJson(i as Map<String, dynamic>))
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
    _fetchDataBuku();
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
          'Tabel Buku',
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
                        builder: (context) => InsertBukuPage(),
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
                        label: Text('ID Buku',
                            style: TextStyle(color: Colors.black))),
                    DataColumn(
                        label: Text('Judul Buku',
                            style: TextStyle(color: Colors.black))),
                    DataColumn(
                        label: Text('ID Penerbit',
                            style: TextStyle(color: Colors.black))),
                    DataColumn(
                        label: Text('ID Pengarang',
                            style: TextStyle(color: Colors.black))),
                    DataColumn(
                        label: Text('Tahun Buku',
                            style: TextStyle(color: Colors.black))),
                    DataColumn(
                        label: Text('Jumlah Buku',
                            style: TextStyle(color: Colors.black))),
                    DataColumn(
                        label: Text('Tanggal Pengadaan',
                            style: TextStyle(color: Colors.black))),
                    DataColumn(
                        label: Text('Aksi',
                            style: TextStyle(color: Colors.black))),
                  ],
                  rows: _listBuku.map(
                    (buku) {
                      return DataRow(
                        cells: [
                          DataCell(Text(buku.id_buku,
                              style: TextStyle(color: Colors.black))),
                          DataCell(Text(buku.judul_buku,
                              style: TextStyle(color: Colors.black))),
                          DataCell(Text(buku.id_penerbit,
                              style: TextStyle(color: Colors.black))),
                          DataCell(Text(buku.id_pengarang,
                              style: TextStyle(color: Colors.black))),
                          DataCell(Text(buku.tahun_buku.toString(),
                              style: TextStyle(color: Colors.black))),
                          DataCell(Text(buku.jumlah_buku.toString(),
                              style: TextStyle(color: Colors.black))),
                          DataCell(Text(buku.tanggal_pengadaan,
                              style: TextStyle(color: Colors.black))),
                          DataCell(
                            Row(
                              children: [
                                IconButton(
                                  icon: Icon(Icons.edit, color: Colors.blue),
                                  onPressed: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (context) => EditBukuPage(
                                          id_buku: buku.id_buku,
                                          judul_buku: buku.judul_buku,
                                          id_penerbit: buku.id_penerbit,
                                          id_pengarang: buku.id_pengarang,
                                          tahun_buku: buku.tahun_buku,
                                          jumlah_buku: buku.jumlah_buku,
                                          tanggal_pengadaan:
                                              buku.tanggal_pengadaan,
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
