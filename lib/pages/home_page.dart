import 'package:flutter/material.dart';
import 'package:kuis_123230219/models/game_data.dart';
import 'package:kuis_123230219/pages/detail_page.dart';
import 'package:kuis_123230219/pages/login_page.dart';
import 'package:kuis_123230219/pages/profile_page.dart';

class HomePage extends StatefulWidget {
  final String username;
  const HomePage({required this.username, super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static final Set<int> _star = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home Page"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProfilePage(username: widget.username),
                ),
              );
            },
            icon: Icon(Icons.person),
          ),
          IconButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
                (route) => false,
              );
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: gameList.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(gameList[index]),
                ),
              );
            },
            child: ListTile(
              leading: Image.network(
                gameList[index].imageUrls.first,
                width: 50,
                height: 75,
                fit: BoxFit.cover,
              ),
              title: Text(gameList[index].name),
              subtitle: Text(gameList[index].price),
              trailing: IconButton(
                icon: Icon(
                  _star.contains(index) ? Icons.star : Icons.star_border,
                  color: _star.contains(index)
                      ? const Color.fromARGB(255, 255, 255, 0)
                      : null,
                ),
                onPressed: () {
                  setState(() {
                    if (_star.contains(index)) {
                      _star.remove(index);
                    } else {
                      _star.add(index);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('berhasil disukai')),
                      );
                    }
                  });
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
