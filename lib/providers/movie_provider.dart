import 'package:wishlist_app/models/movie.dart';
import 'package:flutter/material.dart';

class MovieProvider extends ChangeNotifier {

  final List<Movie> _items = [];

  List<Movie> get items => _items;

  void add(Movie movie) {
    _items.add(movie);
    notifyListeners();
  }

  void remove(Movie movie) {
    _items.remove(movie);
    notifyListeners();
  }

  void limpar() {
    _items.clear(); // aq limpa tudo de uma vez
    notifyListeners();
  }

  int get total => _items.length;
}