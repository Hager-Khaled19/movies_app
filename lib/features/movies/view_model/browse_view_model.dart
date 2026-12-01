import 'package:movies_app/common/base_view_model.dart';
import 'package:movies_app/features/movies/model/movie_model.dart';
import 'package:movies_app/features/movies/repository/movies_repository.dart';

class BrowseViewModel extends BaseViewModel {
  BrowseViewModel({MoviesRepository? repository})
      : _repository = repository ?? const MoviesRepository();

  static const List<String> genres = [
    'action',
    'adventure',
    'animation',
    'biography',
    'drama',
  ];

  final MoviesRepository _repository;

  int _selectedIndex = 0;
  int get selectedIndex => _selectedIndex;

  List<MovieModel> _movies = const [];
  List<MovieModel> get movies => _movies;

  Future<void> load() => _fetch();

  Future<void> selectGenre(int index) async {
    if (_selectedIndex == index) return;
    _selectedIndex = index;
    notifyListeners();
    await _fetch();
  }

  Future<void> _fetch() async {
    final genre = genres[_selectedIndex];
    await runGuarded(() async {
      final data = await _repository.getMoviesByGenre(genre);
      if (genres[_selectedIndex] != genre) return;
      _movies = data;
    });
  }
}