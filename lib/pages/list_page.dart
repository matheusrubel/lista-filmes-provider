import 'package:wishlist_app/providers/movie_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ListPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    final movieList = Provider.of<MovieProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Minha Lista')),

      body: Column(
        children: [
          // aqui lista os filmes
        
          Expanded(
            child: movieList.items.isEmpty
                ? Center(child: Text('Nenhum filme adicionado ainda!'))
                : ListView.builder(
                    itemCount: movieList.items.length,
                    itemBuilder: (context, index) {
                      final item = movieList.items[index];

                      return ListTile(
                        title: Text(item.name),
                        subtitle: Text(item.genre),

                        trailing: IconButton(
                          icon: Icon(Icons.delete),
                          onPressed: () => movieList.remove(item),
                        ),
                      );
                    },
                  ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [

                Text(
                  'Total de filmes: ${movieList.total}',
                  style: TextStyle(fontSize: 20),
                ),

                SizedBox(height: 10),

                ElevatedButton(
                  onPressed: () => movieList.limpar(), // limpa tudo
                  child: Text('Limpar Lista'),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}