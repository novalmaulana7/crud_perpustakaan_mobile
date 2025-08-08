import 'package:frontend/constants/constant.dart';
import 'package:frontend/models/rak_model.dart';
import 'package:frontend/pages/insert/insert_rak_page.dart';
import 'package:frontend/pages/edit/edit_rak_page.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class RakScreen extends StatefulWidget {
  const RakScreen({super.key});

  @override
  State<RakScreen> createState() => _RakScreenState();
}

class _RakScreenState extends State<RakScreen> {
  bool loading = true;
  List<RakModel> _listRak = [];
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _fetchDataRak();
  }

  Future<void> _fetchDataRak() async {
    String url = "$baseUrl/rak";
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
          _listRak = (data['data'] as List)
              .map((i) => RakModel.fromJson(i as Map<String, dynamic>))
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
    _fetchDataRak();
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
          'Tabel Rak',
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
                        builder: (context) => InsertRakPage(),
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
                        label: Text('Kode Rak',
                            style: TextStyle(color: Colors.black))),
                    DataColumn(
                        label: Text('Lokasi',
                            style: TextStyle(color: Colors.black))),
                    DataColumn(
                        label: Text('Aksi',
                            style: TextStyle(color: Colors.black))),
                  ],
                  rows: _listRak.map(
                    (rak) {
                      return DataRow(
                        cells: [
                          DataCell(Text(rak.kode_rak,
                              style: TextStyle(color: Colors.black))),
                          DataCell(Text(rak.lokasi,
                              style: TextStyle(color: Colors.black))),
                          DataCell(
                            Row(
                              children: [
                                IconButton(
                                  icon: Icon(Icons.edit, color: Colors.blue),
                                  onPressed: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (context) => EditRakPage(
                                          kode_rak: rak.kode_rak,
                                          lokasi: rak.lokasi,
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
