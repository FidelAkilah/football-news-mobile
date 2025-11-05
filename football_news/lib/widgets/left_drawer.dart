import 'package:flutter/material.dart';
import 'package:football_news/screens/menu.dart';
import 'package:football_news/screens/newslist_form.dart';
// TODO: Impor halaman News FormPage jika sudah dibuat (kita akan lakukan ini nanti)

class LeftDrawer extends StatelessWidget {
  const LeftDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.blue, // [cite: 54]
            ),
            child: Column(
              children: [
                Text(
                  'Football News', // [cite: 58]
                  textAlign: TextAlign.center, // [cite: 59]
                  style: TextStyle(
                    fontSize: 30, // [cite: 63]
                    fontWeight: FontWeight.bold, // [cite: 64]
                    color: Colors.white, // [cite: 65]
                  ),
                ),
                Padding(padding: EdgeInsets.all(10)), // [cite: 66]
                Text(
                  "Seluruh berita sepak bola terkini di sini!", // [cite: 67]
                  textAlign: TextAlign.center, // Sesuai TODO [cite: 68]
                  style: TextStyle(
                    fontSize: 15, // Sesuai TODO [cite: 68]
                    color: Colors.white, // Sesuai TODO [cite: 68]
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home_outlined), // [cite: 30]
            title: const Text('Home'), // [cite: 31]
            onTap: () {
              // Bagian redirection ke MyHomePage [cite: 32]
              Navigator.pushReplacement( // [cite: 35]
                  context,
                  MaterialPageRoute(
                    builder: (context) => MyHomePage(), // [cite: 38]
                  ));
            },
          ),
          // TODO: Bagian routing ke NewsFormPage akan ditambahkan di sini nanti [cite: 21, 48]
          ListTile(
            leading: const Icon(Icons.post_add), // [cite: 42]
            title: const Text('Add News'), // [cite: 43]
            onTap: () {
              // Bagian redirection ke NewsFormPage [cite: 44]
              Navigator.push( // [cite: 48]
                  context,
                  MaterialPageRoute(
                    builder: (context) => const NewsFormPage(), // [cite: 48]
                  ));
            },
          ),
        ],
      ),
    );
  }
}