import 'package:frontend/constants/constant.dart';
import 'package:frontend/pages/insert/insert_penerbit_page.dart';
import 'package:frontend/pages/edit/edit_penerbit_page.dart';
import 'package:flutter/material.dart';
import 'package:frontend/models/penerbit_model.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class PenerbitScreen extends StatefulWidget {
  const PenerbitScreen({super.key});

  @override
  State<PenerbitScreen> createState() => _PenerbitScreenState();
}

class _PenerbitScreenState extends State<PenerbitScreen> {
  bool loading = true;
  List<PenerbitModel> _listPenerbit = [];
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _fetchDataPenerbit();
  }

  Future<void> _fetchDataPenerbit() async {
    String url = "$baseUrl/penerbit";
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
          _listPenerbit = (data['data'] as List)
              .map((i) => PenerbitModel.formJson(i as Map<String, dynamic>))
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
    _fetchDataPenerbit();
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
          'Tabel Penerbit',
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
                        builder: (context) => InsertPenerbitPage(),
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
                        label: Text('ID Penerbit',
                            style: TextStyle(color: Colors.black))),
                    DataColumn(
                        label: Text('Nama Penerbit',
                            style: TextStyle(color: Colors.black))),
                    DataColumn(
                        label: Text('Alamat Penerbit',
                            style: TextStyle(color: Colors.black))),
                    DataColumn(
                        label: Text('No. Tlp Penerbit',
                            style: TextStyle(color: Colors.black))),
                    DataColumn(
                        label: Text('Aksi',
                            style: TextStyle(color: Colors.black))),
                  ],
                  rows: _listPenerbit.map(
                    (penerbit) {
                      return DataRow(
                        cells: [
                          DataCell(Text(penerbit.id_penerbit,
                              style: TextStyle(color: Colors.black))),
                          DataCell(Text(penerbit.nama_penerbit,
                              style: TextStyle(color: Colors.black))),
                          DataCell(Text(penerbit.alamat_penerbit,
                              style: TextStyle(color: Colors.black))),
                          DataCell(Text(penerbit.notlp_penerbit,
                              style: TextStyle(color: Colors.black))),
                          DataCell(
                            Row(
                              children: [
                                IconButton(
                                  icon: Icon(Icons.edit, color: Colors.blue),
                                  onPressed: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (context) => EditPenerbitPage(
                                          id_penerbit: penerbit.id_penerbit,
                                          nama_penerbit: penerbit.nama_penerbit,
                                          alamat_penerbit:
                                              penerbit.alamat_penerbit,
                                          notlp_penerbit:
                                              penerbit.notlp_penerbit,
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
