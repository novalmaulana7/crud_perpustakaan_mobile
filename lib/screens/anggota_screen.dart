import 'package:frontend/constants/constant.dart';
import 'package:frontend/pages/insert/insert_anggota_page.dart';
import 'package:frontend/pages/edit/edit_anggota_page.dart';
import 'package:flutter/material.dart';
import 'package:frontend/models/anggota_model.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class AnggotaScreen extends StatefulWidget {
  const AnggotaScreen({super.key});

  @override
  State<AnggotaScreen> createState() => _AnggotaScreenState();
}

class _AnggotaScreenState extends State<AnggotaScreen> {
  bool loading = true;
  List<AnggotaModel> _listAnggota = [];
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _fetchDataAnggota();
  }

  void refreshData() {
    setState(() {
      loading = true;
    });
    _fetchDataAnggota();
  }

  Future<void> _fetchDataAnggota() async {
    String url = "$baseUrl/anggota";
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
          _listAnggota =
              (data['data'] as List)
                  .map((i) => AnggotaModel.fromJson(i as Map<String, dynamic>))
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
      print('Fetch error: $e');
      setState(() {
        loading = false;
        errorMessage = 'Error: $e';
      });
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
          'Tabel Anggota',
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
                      MaterialPageRoute(builder: (context) => InsertAnggotaPage()),
                    );
                  },
                  child: Container(
                    height: 35,
                    width: 35,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Icon(Icons.add, color: Colors.redAccent, size: 20),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body:
          loading
              ? Center(child: CircularProgressIndicator())
              : Padding(
                padding: EdgeInsets.all(15),
                child: FittedBox(
                  child: DataTable(
                    columns: [
                      DataColumn(
                        label: Text(
                          'ID Anggota',
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'Nama Anggota',
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'Alamat Anggota',
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'No. Tlp Anggota',
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'Aksi',
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                    ],
                    rows:
                        _listAnggota.map((anggota) {
                          return DataRow(
                            cells: [
                              DataCell(
                                Text(
                                  anggota.id_anggota,
                                  style: TextStyle(color: Colors.black),
                                ),
                              ),
                              DataCell(
                                Text(
                                  anggota.nama_anggota,
                                  style: TextStyle(color: Colors.black),
                                ),
                              ),
                              DataCell(
                                Text(
                                  anggota.alamat_anggota,
                                  style: TextStyle(color: Colors.black),
                                ),
                              ),
                              DataCell(
                                Text(
                                  anggota.notlp_anggota,
                                  style: TextStyle(color: Colors.black),
                                ),
                              ),
                              DataCell(
                                Row(
                                  children: [
                                    IconButton(
                                      icon: Icon(
                                        Icons.edit,
                                        color: Colors.blue,
                                      ),
                                      onPressed: () {
                                        Navigator.of(context).push(
                                          MaterialPageRoute(
                                            builder:
                                                (context) => EditAnggotaPage(
                                                  id_anggota:
                                                      anggota.id_anggota,
                                                  nama_anggota:
                                                      anggota.nama_anggota,
                                                  alamat_anggota:
                                                      anggota.alamat_anggota,
                                                  notlp_anggota:
                                                      anggota.notlp_anggota,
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
                        }).toList(),
                  ),
                ),
              ),
    );
  }
}
