import 'dart:convert';

import 'package:frontend/constants/constant.dart';
import 'package:frontend/models/regbuku_model.dart';
import 'package:frontend/pages/edit/edit_regbuku_page.dart';
import 'package:frontend/pages/insert/insert_regbuku_page.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class RegbukuScreen extends StatefulWidget {
  const RegbukuScreen({super.key});

  @override
  State<RegbukuScreen> createState() => _RegbukuScreenState();
}

class _RegbukuScreenState extends State<RegbukuScreen> {
  bool loading = true;
  List<RegbukuModel> _listRegbuku = [];
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _fetchDataRegBuku();
  }

  Future<void> _fetchDataRegBuku() async {
    String url = "$baseUrl/regbuku";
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
          _listRegbuku =
              (data['data'] as List)
                  .map((i) => RegbukuModel.fromJson(i as Map<String, dynamic>))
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
    _fetchDataRegBuku();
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
          'Tabel RegBuku',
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
                      MaterialPageRoute(builder: (context) => InsertRegbukuPage()),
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
                          'No Registrasi',
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'ID Buku',
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'Kode Rak',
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
                        _listRegbuku.map((regbuku) {
                          return DataRow(
                            cells: [
                              DataCell(
                                Text(
                                  regbuku.no_reg,
                                  style: TextStyle(color: Colors.black),
                                ),
                              ),
                              DataCell(
                                Text(
                                  regbuku.id_buku,
                                  style: TextStyle(color: Colors.black),
                                ),
                              ),
                              DataCell(
                                Text(
                                  regbuku.kode_rak,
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
                                                (context) => EditRegbukuPage(
                                                  no_reg: regbuku.no_reg,
                                                  id_buku: regbuku.id_buku,
                                                  kode_rak: regbuku.kode_rak,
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
