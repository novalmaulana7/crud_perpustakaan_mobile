import 'package:frontend/home/widget_list_table.dart';
import 'package:frontend/screens/buku_screen.dart';
import 'package:frontend/screens/penerbit_screen.dart';
import 'package:frontend/screens/pengarang_screen.dart';
import 'package:frontend/screens/pinjaman_screen.dart';
import 'package:frontend/screens/rak_screen.dart';
import 'package:frontend/screens/regbuku_screen.dart';
import 'package:flutter/material.dart';
import 'package:frontend/screens/anggota_screen.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lucide_icons/lucide_icons.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Echo_Perpustakaan",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.black, Colors.white],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
      ),
      body: Align(
        alignment: Alignment.center,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 50,
                  width: 50,
                  color: Colors.transparent,
                  child: SvgPicture.asset(
                    'assets/images/database.svg',
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(width: 20),
                Text(
                  'DB_PERPUSTAKAAN',
                  style: TextStyle(
                    fontFamily: 'hansief',
                    color: Colors.black,
                    fontSize: 24,
                  ),
                ),
              ],
            ),
            SizedBox(height: 25),
            Container(
              width: MediaQuery.of(context).size.width,
              margin: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 3)],
              ),
              child: Column(
                children: [
                  Text(
                    'List Table :',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  SizedBox(height: 10),

                  // Anggota Screen
                  widgetListTable(
                    context: context,
                    icon: Icon(LucideIcons.user, color: Colors.white, size: 20),
                    title: "tb_anggota",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AnggotaScreen(),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 10),

                  // Pengarang Screen
                  widgetListTable(
                    context: context,
                    icon: Icon(
                      LucideIcons.feather,
                      color: Colors.white,
                      size: 20,
                    ),
                    title: "tb_pengarang",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PengarangScreen(),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 10),

                  // Penerbit Screen
                  widgetListTable(
                    context: context,
                    icon: Icon(
                      LucideIcons.bookOpen,
                      color: Colors.white,
                      size: 20,
                    ),
                    title: "tb_Penerbit",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PenerbitScreen(),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 10),

                  // Buku Screen
                  widgetListTable(
                    context: context,
                    icon: Icon(LucideIcons.book, color: Colors.white, size: 20),
                    title: "tb_buku",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => BukuScreen()),
                      );
                    },
                  ),
                  SizedBox(height: 10),

                  // Regbuku Screen
                  widgetListTable(
                    context: context,
                    icon: Icon(
                      LucideIcons.library,
                      color: Colors.white,
                      size: 20,
                    ),
                    title: "tb_regbuku",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RegbukuScreen(),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 10),

                  // Rak Screen
                  widgetListTable(
                    context: context,
                    icon: Icon(LucideIcons.user, color: Colors.white, size: 20),
                    title: "tb_rak",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => RakScreen()),
                      );
                    },
                  ),
                  SizedBox(height: 10),

                  // Pinjaman Screen
                  widgetListTable(
                    context: context,
                    icon: Icon(
                      LucideIcons.heartHandshake,
                      color: Colors.white,
                      size: 20,
                    ),
                    title: "tb_pinjaman",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PinjamanScreen(),
                        ),
                      );
                    },
                  ),

                  SizedBox(height: 15),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
