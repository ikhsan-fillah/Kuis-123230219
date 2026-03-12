import 'package:flutter/material.dart';
import 'package:kuis_123230219/models/game_data.dart';

class DetailPage extends StatelessWidget {
  final GameStore game;
  const DetailPage(this.game, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'game Detail',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        controller: ScrollController(),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(
                game.imageUrls.first,
                width: double.infinity,
                height: 300,
                // fit: BoxFit.cover,
              ),
              const SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    game.name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(game.releaseDate, style: const TextStyle(fontSize: 16)),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'Price : ${game.price}',
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 8),
              Text(game.about, style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 8),
              // Text(
              //   'Genre : ${game.genre}',
              //   style: const TextStyle(fontSize: 16),
              // ),
              // const SizedBox(height: 8),
              // Text(
              //   'Casts : ${game.casts.join(', ')}',
              //   style: const TextStyle(fontSize: 16),
              // ),
              // const SizedBox(height: 8),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.center,
              //   children: [
              //     Icon(Icons.star, color: Colors.amber),
              //     const SizedBox(width: 4),
              //     Text(
              //       'Rated: ${game.rating.toStringAsFixed(1)}',
              //       style: const TextStyle(
              //         fontSize: 16,
              //         fontWeight: FontWeight.bold,
              //       ),
              //     ),
              //   ],
              // ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                  backgroundColor: const Color.fromARGB(255, 167, 167, 167),
                  foregroundColor: const Color.fromARGB(255, 34, 34, 34),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                child: const Text(
                  'Download',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
