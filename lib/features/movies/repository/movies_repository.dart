import 'package:movies_app/features/movies/model/movie_model.dart';

class MoviesRepository {
  const MoviesRepository();

  static const List<String> _shots = [
    'assets/images/screenshot_1.png',
  ];

  static const List<MovieModel> _movies = [
    MovieModel(
      id: 1,
      title: '1917',
      year: 2019,
      rating: 7.7,
      runtime: 119,
      likes: 15,
      genres: ['drama'],
      poster: 'assets/images/poster6.png',
      screenshots: _shots,
    ),
    MovieModel(
      id: 2,
      title: 'Captain America: The First Avenger',
      year: 2011,
      rating: 6.9,
      runtime: 124,
      likes: 12,
      genres: ['action', 'adventure'],
      poster: 'assets/images/poster8.png',
      screenshots: _shots,
      tags: ['marvel'],
    ),
    MovieModel(
      id: 3,
      title: 'The Dark Knight',
      year: 2008,
      rating: 9.0,
      runtime: 152,
      likes: 52,
      genres: ['action', 'drama'],
      poster: 'assets/images/poster9.png',
      screenshots: _shots,
    ),
    MovieModel(
      id: 4,
      title: 'Black Widow',
      year: 2021,
      rating: 6.7,
      runtime: 134,
      likes: 14,
      genres: ['action', 'adventure'],
      poster: 'assets/images/black_widow.png',
      screenshots: _shots,
      tags: ['marvel'],
    ),
    MovieModel(
      id: 5,
      title: 'Doctor Strange in the Multiverse of Madness',
      year: 2022,
      rating: 7.6,
      runtime: 90,
      likes: 15,
      genres: ['action', 'adventure'],
      poster: 'assets/images/doctor_strange.png',
      screenshots: _shots,
      tags: ['marvel'],
    ),
    MovieModel(
      id: 6,
      title: 'Captain America: Civil War',
      year: 2016,
      rating: 7.8,
      runtime: 147,
      likes: 24,
      genres: ['action', 'adventure'],
      poster: 'assets/images/civil_war.png',
      screenshots: _shots,
      tags: ['marvel'],
    ),
    MovieModel(
      id: 7,
      title: 'Iron Man 3',
      year: 2013,
      rating: 7.1,
      runtime: 130,
      likes: 18,
      genres: ['action', 'adventure'],
      poster: 'assets/images/iron_man.png',
      screenshots: _shots,
      tags: ['marvel'],
    ),
    MovieModel(
      id: 8,
      title: 'The Avengers',
      year: 2012,
      rating: 8.0,
      runtime: 143,
      likes: 40,
      genres: ['action', 'adventure'],
      poster: 'assets/images/avengers.png',
      screenshots: _shots,
      tags: ['marvel'],
    ),
    MovieModel(
      id: 9,
      title: 'Joker',
      year: 2019,
      rating: 8.4,
      runtime: 122,
      likes: 31,
      genres: ['drama'],
      poster: 'assets/images/joker.png',
      screenshots: _shots,
    ),
    MovieModel(
      id: 10,
      title: 'Oppenheimer',
      year: 2023,
      rating: 8.3,
      runtime: 180,
      likes: 36,
      genres: ['biography', 'drama'],
      poster: 'assets/images/poster3.png',
      screenshots: _shots,
    ),
    MovieModel(
      id: 11,
      title: 'Bad Boys: Ride or Die',
      year: 2024,
      rating: 6.8,
      runtime: 115,
      likes: 9,
      genres: ['action'],
      poster: 'assets/images/poster4.png',
      screenshots: _shots,
    ),
    MovieModel(
      id: 12,
      title: 'Baby Driver',
      year: 2017,
      rating: 7.6,
      runtime: 113,
      likes: 10,
      genres: ['action'],
      poster: 'assets/images/poster7.png',
      screenshots: _shots,
    ),
  ];

  Future<List<MovieModel>> getMovies() async => _movies;

  Future<List<MovieModel>> getMoviesByGenre(String genre) async {
    return _movies.where((movie) => movie.genres.contains(genre)).toList();
  }

  Future<List<MovieModel>> searchMovies(String query) async {
    final text = query.trim().toLowerCase();
    if (text.isEmpty) return const [];
    return _movies.where((movie) {
      final inTitle = movie.title.toLowerCase().contains(text);
      final inTags = movie.tags.any((tag) => tag.contains(text));
      return inTitle || inTags;
    }).toList();
  }
}