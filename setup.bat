@echo off

echo Criando arquivos do projeto...

:: main.dart
(
echo import 'package:wishlist_app/pages/movie_page.dart';
echo import 'package:wishlist_app/providers/movie_provider.dart';
echo import 'package:flutter/material.dart';
echo import 'package:provider/provider.dart';
echo.
echo void main^(^) {
echo   runApp^(
echo     ChangeNotifierProvider^(
echo       create: ^(_^) =^> MovieProvider^(^), // registra o provider
echo       child: MyApp^(^),
echo     ^),
echo   ^);
echo }
echo.
echo class MyApp extends StatelessWidget {
echo   @override
echo   Widget build^(BuildContext context^) {
echo     return MaterialApp^(
echo       debugShowCheckedModeBanner: false,
echo       title: 'Lista de Filmes',
echo       theme: ThemeData^(primarySwatch: Colors.red^),
echo       home: MoviePage^(^),
echo     ^);
echo   }
echo }
) > lib\main.dart

:: movie.dart
(
echo class Movie {
echo   final String name;
echo   final String genre;
echo.
echo   Movie^({required this.name, required this.genre}^);
echo }
) > lib\models\movie.dart

:: movie_provider.dart
(
echo import 'package:wishlist_app/models/movie.dart';
echo import 'package:flutter/material.dart';
echo.
echo class MovieProvider extends ChangeNotifier {
echo.
echo   final List^<Movie^> _items = [];
echo.
echo   List^<Movie^> get items =^> _items;
echo.
echo   void add^(Movie movie^) {
echo     _items.add^(movie^);
echo     notifyListeners^(^);
echo   }
echo.
echo   void remove^(Movie movie^) {
echo     _items.remove^(movie^);
echo     notifyListeners^(^);
echo   }
echo.
echo   int get total =^> _items.length;
echo }
) > lib\providers\movie_provider.dart

:: movie_page.dart
(
echo import 'package:wishlist_app/models/movie.dart';
echo import 'package:wishlist_app/pages/list_page.dart';
echo import 'package:wishlist_app/providers/movie_provider.dart';
echo import 'package:flutter/material.dart';
echo import 'package:provider/provider.dart';
echo.
echo class MoviePage extends StatelessWidget {
echo   final List^<Movie^> movies = [
echo     Movie^(name: 'Interestelar', genre: 'Ficcao Cientifica'^),
echo     Movie^(name: 'Parasita', genre: 'Drama'^),
echo     Movie^(name: 'Coringa', genre: 'Suspense'^),
echo     Movie^(name: 'Duna', genre: 'Ficcao Cientifica'^),
echo     Movie^(name: 'O Poderoso Chefao', genre: 'Crime'^),
echo     Movie^(name: 'Whiplash', genre: 'Drama'^),
echo   ];
echo.
echo   @override
echo   Widget build^(BuildContext context^) {
echo     return Scaffold^(
echo       appBar: AppBar^(
echo         title: Text^('Filmes'^),
echo         actions: [
echo           IconButton^(
echo             icon: Icon^(Icons.list^),
echo             onPressed: ^(^) {
echo               Navigator.push^(
echo                 context,
echo                 MaterialPageRoute^(builder: ^(_^) =^> ListPage^(^)^),
echo               ^);
echo             },
echo           ^)
echo         ],
echo       ^),
echo       body: ListView.builder^(
echo         itemCount: movies.length,
echo         itemBuilder: ^(context, index^) {
echo           final movie = movies[index];
echo           return ListTile^(
echo             title: Text^(movie.name^),
echo             subtitle: Text^(movie.genre^),
echo             trailing: ElevatedButton^(
echo               child: Text^('Adicionar'^),
echo               onPressed: ^(^) {
echo                 Provider.of^<MovieProvider^>^(context, listen: false^)
echo                     .add^(movie^);
echo               },
echo             ^),
echo           ^);
echo         },
echo       ^),
echo     ^);
echo   }
echo }
) > lib\pages\movie_page.dart

:: list_page.dart
(
echo import 'package:wishlist_app/providers/movie_provider.dart';
echo import 'package:flutter/material.dart';
echo import 'package:provider/provider.dart';
echo.
echo class ListPage extends StatelessWidget {
echo   @override
echo   Widget build^(BuildContext context^) {
echo     final movieList = Provider.of^<MovieProvider^>^(context^);
echo     return Scaffold^(
echo       appBar: AppBar^(title: Text^('Minha Lista'^)^),
echo       body: Column^(
echo         children: [
echo           Expanded^(
echo             child: ListView.builder^(
echo               itemCount: movieList.items.length,
echo               itemBuilder: ^(context, index^) {
echo                 final item = movieList.items[index];
echo                 return ListTile^(
echo                   title: Text^(item.name^),
echo                   subtitle: Text^(item.genre^),
echo                   trailing: IconButton^(
echo                     icon: Icon^(Icons.delete^),
echo                     onPressed: ^(^) =^> movieList.remove^(item^),
echo                   ^),
echo                 ^);
echo               },
echo             ^),
echo           ^),
echo           Padding^(
echo             padding: const EdgeInsets.all^(16^),
echo             child: Column^(
echo               children: [
echo                 Text^(
echo                   'Total de filmes: ${movieList.total}',
echo                   style: TextStyle^(fontSize: 20^),
echo                 ^),
echo                 SizedBox^(height: 10^),
echo                 ElevatedButton^(
echo                   onPressed: ^(^) {},
echo                   child: Text^('Limpar Lista'^),
echo                 ^)
echo               ],
echo             ^),
echo           ^)
echo         ],
echo       ^),
echo     ^);
echo   }
echo }
) > lib\pages\list_page.dart

echo.
echo Arquivos criados! Agora rode: flutter pub get
