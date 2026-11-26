import 'package:flutter/material.dart';

import '../database/jokes.dart';

class Jokescreen extends StatefulWidget {
  const Jokescreen({super.key});

  @override
  State<Jokescreen> createState() => _JokescreenState();
}

class _JokescreenState extends State<Jokescreen> {
  int? _favoriteJokeID;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Favorite Jokes',
          style: TextStyle(color: Colors.black87),
        ),
        backgroundColor: Colors.green.shade300,
        elevation: 0,
      ),
      body: ListView.builder(
        itemCount: jokes.length,
        itemBuilder: (context, index) {
          final joke = jokes[index];

          return JokeTile(
            joke: joke,
            isFav: _favoriteJokeID == joke.id,
            favToggle: () {
              setState(() {
                if (_favoriteJokeID == joke.id) {
                  _favoriteJokeID = null;
                } else {
                  _favoriteJokeID = joke.id;
                }
              });
            },
          );
        },
      ),
    );
  }
}

class JokeTile extends StatelessWidget {
  final Joke joke;
  final bool isFav;
  final VoidCallback favToggle;

  const JokeTile({
    super.key,
    required this.joke,
    required this.isFav,
    required this.favToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          title: Text(
            joke.title,
            style: const TextStyle(
              color: Color(0xFF5CB85C),
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Text(
              joke.description,
              style: const TextStyle(color: Colors.black87, fontSize: 14),
            ),
          ),
          trailing: IconButton(
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: isFav ? Colors.red : Colors.grey,
            ),
            onPressed: favToggle,
          ),
        ),
        const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
      ],
    );
  }
}
