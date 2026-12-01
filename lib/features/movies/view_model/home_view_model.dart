import 'package:flutter/material.dart';
import 'package:movies_app/common/base_view_model.dart';
import 'package:movies_app/features/movies/model/movie_model.dart';
import 'package:movies_app/features/movies/repository/movies_repository.dart';

class HomeViewModel extends BaseViewModel {
  HomeViewModel({MoviesRepository? repository})
      : _repository = repository ?? const MoviesRepository();

  static const List<int> _featuredIds = [12, 1, 2, 3, 4];
  static const List<String> _genreOrder = ['action'];
  static const int _initialPage = 1;

  final MoviesRepository _repository;
  final PageController pageController = PageController(
    viewportFraction: 0.5,
    initialPage: _initialPage,
  );

  List<MovieModel> _movies = const [];

  int _currentIndex = _initialPage;
  int get currentIndex => _currentIndex;

  List<MovieModel> get featured {
    final byId = {for (final movie in _movies) movie.id: movie};
    return [
      for (final id in _featuredIds)
        if (byId[id] != null) byId[id]!,
    ];
  }

  Map<String, List<MovieModel>> get categories {
    final map = <String, List<MovieModel>>{};
    for (final genre in _genreOrder) {
      final list =
      _movies.where((movie) => movie.genres.contains(genre)).toList();
      if (list.isNotEmpty) map[genre] = list;
    }
    return map;
  }

  Future<void> load() async {
    await runGuarded(() async {
      _movies = await _repository.getMovies();
    });
  }

  void onPageChanged(int index) {
    if (_currentIndex == index) return;
    _currentIndex = index;
    notifyListeners();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}