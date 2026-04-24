import 'package:wishlist_app/pages/movie_page.dart';
import 'package:wishlist_app/providers/movie_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => MovieProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lista de Filmes',
      theme: ThemeData(primarySwatch: Colors.red),
      home: MoviePage(),
    );
  }
}