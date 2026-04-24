import 'package:wishlist_app/models/movie.dart';
import 'package:wishlist_app/pages/list_page.dart';
import 'package:wishlist_app/providers/movie_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MoviePage extends StatelessWidget {
  final List<Movie> movies = [
    Movie(name: 'Interestelar', genre: 'Ficção Científica'),
    Movie(name: 'Parasita', genre: 'Drama'),
    Movie(name: 'Coringa', genre: 'Suspense'),
    Movie(name: 'Duna', genre: 'Ficção Científica'),
    Movie(name: 'O Poderoso Chefão', genre: 'Crime'),
    Movie(name: 'Whiplash', genre: 'Drama'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Filmes'),
      ),

      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: movies.length,
              itemBuilder: (context, index) {
                final movie = movies[index];

                return ListTile(
                  title: Text(movie.name),
                  subtitle: Text(movie.genre),

                  trailing: ElevatedButton(
                    child: Text('Adicionar'),
                    onPressed: () {
                      Provider.of<MovieProvider>(context, listen: false)
                          .add(movie);

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('${movie.name} adicionado!')),
                      );
                    },
                  ),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: Icon(Icons.movie),
                label: Text('Ver Minha Lista de Filmes'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ListPage()),
                  );
                },
              ),
            ),
          )
        ],
      ),
    );
  }
}