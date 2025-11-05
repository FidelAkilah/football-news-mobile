import 'package:flutter/material.dart';
import 'package:football_news/widgets/left_drawer.dart'; // Impor drawer [cite: 96]

class NewsFormPage extends StatefulWidget { // [cite: 97]
  const NewsFormPage({super.key}); // [cite: 99]

  @override
  State<NewsFormPage> createState() => _NewsFormPageState(); // [cite: 101]
}

class _NewsFormPageState extends State<NewsFormPage> { // [cite: 102]
  final _formKey = GlobalKey<FormState>(); // [cite: 128]
  String _title = ""; // [cite: 139]
  String _content = ""; // [cite: 140]
  String _category = "update"; // [cite: 141]
  String _thumbnail = ""; // [cite: 142]
  bool _isFeatured = false; // [cite: 143]
  final List<String> _categories = const [ // [cite: 144]
    'transfer', // [cite: 146]
    'update', // [cite: 147]
    'exclusive', // [cite: 148]
    'match', // [cite: 149]
    'rumor', // [cite: 150]
    'analysis', // [cite: 151]
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold( // [cite: 107]
      appBar: AppBar( // [cite: 108]
        title: const Center( // [cite: 109]
          child: Text(
            'Add News Form', // [cite: 113]
          ),
        ),
        backgroundColor: Colors.indigo, // [cite: 114]
        foregroundColor: Colors.white, // [cite: 115]
      ),
      drawer: const LeftDrawer(), // Tambahkan drawer [cite: 117]
      body: Form( // [cite: 118]
        key: _formKey, // [cite: 131]
        child: SingleChildScrollView( // [cite: 119]
          child: Column( // [cite: 156]
            crossAxisAlignment: CrossAxisAlignment.start, // [cite: 161]
            children: [
              // === Title === [cite: 163]
              Padding(
                padding: const EdgeInsets.all(8.0), // [cite: 165]
                child: TextFormField( // [cite: 165]
                  decoration: InputDecoration(
                    hintText: "Judul Berita", // [cite: 168]
                    labelText: "Judul Berita", // [cite: 169]
                    border: OutlineInputBorder( // [cite: 170]
                      borderRadius: BorderRadius.circular(5.0), // [cite: 172]
                    ),
                  ),
                  onChanged: (String? value) { // [cite: 173]
                    setState(() {
                      _title = value!; // [cite: 175]
                    });
                  },
                  validator: (String? value) { // [cite: 178]
                    if (value == null || value.isEmpty) { // [cite: 180]
                      return "Judul tidak boleh kosong!"; // [cite: 182]
                    }
                    return null; // [cite: 183]
                  },
                ),
              ),
              // === Content === [cite: 188]
              Padding(
                padding: const EdgeInsets.all(8.0), // [cite: 190]
                child: TextFormField( // [cite: 191]
                  maxLines: 5, // [cite: 192]
                  decoration: InputDecoration(
                    hintText: "Isi Berita", // [cite: 195]
                    labelText: "Isi Berita", // [cite: 196]
                    border: OutlineInputBorder( // [cite: 197]
                      borderRadius: BorderRadius.circular(5.0), // [cite: 199]
                    ),
                  ),
                  onChanged: (String? value) { // [cite: 200]
                    setState(() {
                      _content = value!; // [cite: 203]
                    });
                  },
                  validator: (String? value) { // [cite: 205]
                    if (value == null || value.isEmpty) { // [cite: 207]
                      return "Isi berita tidak boleh kosong!"; // [cite: 209]
                    }
                    return null; // [cite: 210]
                  },
                ),
              ),
              // === Category === [cite: 212]
              Padding(
                padding: const EdgeInsets.all(8.0), // [cite: 214]
                child: DropdownButtonFormField<String>( // [cite: 214]
                  decoration: InputDecoration(
                    labelText: "Kategori", // [cite: 217]
                    border: OutlineInputBorder( // [cite: 218]
                      borderRadius: BorderRadius.circular(5.0), // [cite: 220]
                    ),
                  ),
                  value: _category, // [cite: 221]
                  items: _categories // [cite: 222]
                      .map((cat) => DropdownMenuItem( // [cite: 223]
                            value: cat, // [cite: 224]
                            child: Text( // [cite: 225]
                                cat[0].toUpperCase() + cat.substring(1)), // [cite: 226]
                          ))
                      .toList(), // [cite: 229]
                  onChanged: (String? newValue) { // [cite: 230]
                    setState(() {
                      _category = newValue!; // [cite: 233]
                    });
                  },
                ),
              ),
              // === Thumbnail URL === [cite: 235]
              Padding(
                padding: const EdgeInsets.all(8.0), // [cite: 237]
                child: TextFormField( // [cite: 237]
                  decoration: InputDecoration(
                    hintText: "URL Thumbnail (opsional)", // [cite: 240]
                    labelText: "URL Thumbnail", // [cite: 241]
                    border: OutlineInputBorder( // [cite: 242]
                      borderRadius: BorderRadius.circular(5.0), // [cite: 244]
                    ),
                  ),
                  onChanged: (String? value) { // [cite: 245]
                    setState(() {
                      _thumbnail = value!; // [cite: 247]
                    });
                  },
                ),
              ),
              // === Is Featured === [cite: 252]
              Padding(
                padding: const EdgeInsets.all(8.0), // [cite: 254]
                child: SwitchListTile( // [cite: 255]
                  title: const Text("Tandai sebagai Berita Unggulan"), // [cite: 256]
                  value: _isFeatured, // [cite: 257]
                  onChanged: (bool value) { // [cite: 258]
                    setState(() {
                      _isFeatured = value; // [cite: 260]
                    });
                  },
                ),
              ),
              // === Tombol Simpan === [cite: 264]
              Align(
                alignment: Alignment.bottomCenter, // [cite: 266]
                child: Padding(
                  padding: const EdgeInsets.all(8.0), // [cite: 268]
                  child: ElevatedButton( // [cite: 269]
                    style: ButtonStyle(
                      backgroundColor:
                          MaterialStateProperty.all(Colors.indigo), // [cite: 273]
                    ),
                    onPressed: () { // [cite: 274]
                      if (_formKey.currentState!.validate()) { // [cite: 275]
                        // Menampilkan data (dari Tutorial 3) [cite: 305]
                        showDialog(
                          context: context, // [cite: 277, 315]
                          builder: (context) { // [cite: 278, 316]
                            return AlertDialog( // [cite: 279, 317]
                              title: const Text('Berita berhasil disimpan!'), // [cite: 280, 318]
                              content: SingleChildScrollView( // [cite: 319]
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start, // [cite: 322]
                                  children: [
                                    Text('Judul: $_title'), // [cite: 325]
                                    Text('Isi: $_content'), // [cite: 326]
                                    Text('Kategori: $_category'), // [cite: 327]
                                    Text('Thumbnail: $_thumbnail'), // [cite: 328]
                                    Text('Unggulan: ${_isFeatured ? "Ya" : "Tidak"}'), // [cite: 330]
                                  ],
                                ),
                              ),
                              actions: [
                                TextButton( // [cite: 282, 339]
                                  child: const Text('OK'), // [cite: 283, 341]
                                  onPressed: () { // [cite: 284, 342]
                                    Navigator.pop(context); // [cite: 285, 344]
                                    _formKey.currentState!.reset(); // [cite: 286, 345]
                                  },
                                ),
                              ],
                            );
                          },
                        );
                      }
                    },
                    child: const Text(
                      "Simpan", // [cite: 295]
                      style: TextStyle(color: Colors.white), // [cite: 297]
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}