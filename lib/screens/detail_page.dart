import 'package:bikin_data/models/animalList.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailPage extends StatefulWidget {
  final int index;
  const DetailPage({super.key, required this.index});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool _like = false;
  @override
  Widget build(BuildContext context) {
    final animal = dummyAnimals[widget.index];

    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Color(0XFF008DDA), size: 30),
        backgroundColor: const Color(0XFF41C9E2),
        title: Text(
          animal.name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0XFF008DDA),
            fontSize: 20,
          ),
        ),
      ),
      body: SingleChildScrollView(
        // supaya bisa discroll kalau panjang
        padding: const EdgeInsets.all(16.0), // padding biar rapi
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Poster
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  animal.image,
                  fit: BoxFit.cover,
                  width: 200,
                  height: 300,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Info utama
            Text("Name : ${animal.name}", style: _infoStyle),
            Text("Type : ${animal.type}", style: _infoStyle),
            Text("Weight : ${animal.weight}", style: _infoStyle),
            Text("Habitat : ${animal.habitat}", style: _infoStyle),
            Text("Height : ${animal.height}", style: _infoStyle),
            Text("Activities : ${animal.activities}", style: _infoStyle),

            const SizedBox(height: 12),

            // Animal URL
            const Text(
              "More Info",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            ElevatedButton(
              onPressed: () {
                _launchURL(animal.wikipedia);
              },
              child: Text(
                animal.wikipedia,
                style: const TextStyle(
                  color: Colors.blue,
                  // decoration: TextDecoration.underline,
                ),
              ),
            ),

            IconButton(
              onPressed: () {
                setState(() {
                  _like = !_like;
                });
              },
              icon: Icon(
                _like ? Icons.favorite : Icons.favorite_border_outlined,
                color: Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _launchURL(String urlString) async {
    final url = Uri.parse(urlString);

    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      throw 'rusak';
    }
  }
}

// style untuk info
const TextStyle _infoStyle = TextStyle(fontSize: 14, height: 1.5);
