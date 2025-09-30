import 'package:bikin_data/models/animalList.dart';
import 'package:bikin_data/screens/login_page.dart';
import 'package:bikin_data/screens/detail_page.dart';
// import 'package:bikin_data/screens/profile_page.dart';
import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';

class HomePage extends StatelessWidget {
  final String username;
  final String? alamat;
  const HomePage({super.key, required this.username, this.alamat});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // automaticallyImplyLeading: false, udah gaperlu
        backgroundColor: const Color(0XFF41C9E2),
        title: const Text(
          "Home Page",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0XFF008DDA),
            fontSize: 20,
          ),
        ),
        actions: [
          // IconButton(
          //   onPressed: () {
          //     // ini nanti ada back buttonnya
          //     Navigator.push(
          //       context,
          //       MaterialPageRoute(
          //         builder: (context) {
          //           return ProfilePage();
          //         },
          //       ),
          //     );
          //   },
          //   icon: const Icon(Icons.person, color: Color(0XFF008DDA)),
          // ),
          IconButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return LoginPage();
                  },
                ),
                (route) => false,
              );
            },
            icon: Icon(Icons.logout_outlined, color: Colors.red),
          ),
        ],
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              "Selamat datang kakak $username",
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 25),
            ),
          ),

          Expanded(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                ),
                itemBuilder: (context, index) {
                  return _gameCard(context, index);
                },
                itemCount: dummyAnimals.length,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _gameCard(context, int index) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return DetailPage(index: index);
            },
          ),
        );
      },
      child: Container(
        height: 280,
        decoration: BoxDecoration(
          color: Color(0XFFF7EEDD),
          borderRadius: BorderRadius.all(Radius.circular(15)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Bagian gambar
            Container(
              padding: const EdgeInsets.all(8.0),

              height: 130,
              width: double.infinity,
              child: Image.network(
                dummyAnimals[index].image,
                // fit: BoxFit.contain,
              ),
            ),

            // Bagian teks
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Center(
                      child: Text(
                        dummyAnimals[index].name,
                        style: TextStyle(fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                        softWrap: true,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                      ),
                    ),

                    const SizedBox(height: 4),
                    Text("Type : ${dummyAnimals[index].type}"),
                    Text("Habitat : ${dummyAnimals[index].habitat}"),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  //   void _launchURL() async {
  //     final url = Uri.parse('https://spada.upnyk.ac.id');

  //     if (await canLaunchUrl(url)) {
  //       await launchUrl(url, mode: LaunchMode.externalApplication);
  //     } else {
  //       throw 'rusak';
  //     }
  //   }
}
