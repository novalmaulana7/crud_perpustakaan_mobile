import 'package:frontend/constants/constant.dart';
import 'package:frontend/models/pinjaman_model.dart';
import 'package:frontend/pages/insert/insert_pinjaman_page.dart';
import 'package:frontend/pages/edit/edit_pinjaman_page.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class PinjamanScreen extends StatefulWidget {
  const PinjamanScreen({super.key});

  @override
  State<PinjamanScreen> createState() => _PinjamanScreenState();
}

class _PinjamanScreenState extends State<PinjamanScreen> {
  bool loading = true;
  List<PinjamanModel> _listPinjaman = [];
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _fetchDataPinjaman();
  }

  Future<void> _fetchDataPinjaman() async {
    String url = "$baseUrl/pinjaman";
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
          _listPinjaman = (data['data'] as List)
              .map((i) => PinjamanModel.fromJson(i as Map<String, dynamic>))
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
    _fetchDataPinjaman();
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
          'Tabel Pinjaman',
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
                        builder: (context) => InsertPinjamanPage(),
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
                        label: Text('Kode Transaksi',
                            style: TextStyle(color: Colors.black))),
                    DataColumn(
                        label: Text('ID Anggota',
                            style: TextStyle(color: Colors.black))),
                    DataColumn(
                        label: Text('ID Buku',
                            style: TextStyle(color: Colors.black))),
                    DataColumn(
                        label: Text('Jumlah Pinjam',
                            style: TextStyle(color: Colors.black))),
                    DataColumn(
                        label: Text('Tanggal Pinjam',
                            style: TextStyle(color: Colors.black))),
                    DataColumn(
                        label: Text('Tanggal Kembali',
                            style: TextStyle(color: Colors.black))),
                    DataColumn(
                        label: Text('Denda',
                            style: TextStyle(color: Colors.black))),
                    DataColumn(
                        label: Text('Aksi',
                            style: TextStyle(color: Colors.black))),
                  ],
                  rows: _listPinjaman.map(
                    (pinjaman) {
                      return DataRow(
                        cells: [
                          DataCell(Text(pinjaman.kode_transaksi,
                              style: TextStyle(color: Colors.black))),
                          DataCell(Text(pinjaman.id_anggota,
                              style: TextStyle(color: Colors.black))),
                          DataCell(Text(pinjaman.id_buku,
                              style: TextStyle(color: Colors.black))),
                          DataCell(Text(pinjaman.jumlah_pinjam.toString(),
                              style: TextStyle(color: Colors.black))),
                          DataCell(Text(pinjaman.tanggal_pinjam,
                              style: TextStyle(color: Colors.black))),
                          DataCell(Text(pinjaman.tanggal_kembali,
                              style: TextStyle(color: Colors.black))),
                          DataCell(Text(pinjaman.denda.toString(),
                              style: TextStyle(color: Colors.black))),
                          DataCell(
                            Row(
                              children: [
                                IconButton(
                                  icon: Icon(Icons.edit, color: Colors.blue),
                                  onPressed: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (context) => EditPinjamanPage(
                                          kode_transaksi:
                                              pinjaman.kode_transaksi,
                                          id_anggota: pinjaman.id_anggota,
                                          id_buku: pinjaman.id_buku,
                                          jumlah_pinjam: pinjaman.jumlah_pinjam,
                                          tanggal_pinjam:
                                              pinjaman.tanggal_pinjam,
                                          tanggal_kembali:
                                              pinjaman.tanggal_kembali,
                                          denda: pinjaman.denda,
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
