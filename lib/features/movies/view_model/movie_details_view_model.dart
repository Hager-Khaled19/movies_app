import 'package:movies_app/common/base_view_model.dart';
import 'package:movies_app/features/movies/model/movie_model.dart';
import 'package:movies_app/features/movies/repository/user_movies_repository.dart';

class MovieDetailsViewModel extends BaseViewModel {
  MovieDetailsViewModel({
    required this.movie,
    UserMoviesRepository? repository,
  }) : _repository = repository ?? UserMoviesRepository();

  final MovieModel movie;
  final UserMoviesRepository _repository;

  bool _isSaved = false;
  bool get isSaved => _isSaved;

  bool _closed = false;

  Future<void> load() async {
    await runGuarded(() async {
      _isSaved = await _repository.isInWatchlist(movie.id);
    });
  }

  Future<void> toggleSaved() async {
    final next = !_isSaved;
    _isSaved = next;
    notifyListeners();

    final success = await runGuarded(() {
      return next
          ? _repository.addToWatchlist(movie)
          : _repository.removeFromWatchlist(movie.id);
    });

    if (!success && !_closed) {
      _isSaved = !next;
      notifyListeners();
    }
  }

  Future<void> watch() async {
    await runGuarded(() => _repository.addToHistory(movie));
  }

  @override
  void dispose() {
    _closed = true;
    super.dispose();
  }
}