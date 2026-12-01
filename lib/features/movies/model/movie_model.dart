class MovieModel {
  const MovieModel({
    required this.id,
    required this.title,
    required this.year,
    required this.rating,
    required this.runtime,
    required this.likes,
    required this.genres,
    required this.poster,
    this.screenshots = const [],
    this.tags = const [],
  });

  final int id;
  final String title;
  final int year;
  final double rating;
  final int runtime;
  final int likes;
  final List<String> genres;
  final String poster;
  final List<String> screenshots;
  final List<String> tags;

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'year': year,
    'rating': rating,
    'runtime': runtime,
    'likes': likes,
    'genres': genres,
    'poster': poster,
    'screenshots': screenshots,
    'tags': tags,
  };

  factory MovieModel.fromMap(Map<String, dynamic> map) => MovieModel(
    id: (map['id'] as num?)?.toInt() ?? 0,
    title: map['title'] as String? ?? '',
    year: (map['year'] as num?)?.toInt() ?? 0,
    rating: (map['rating'] as num?)?.toDouble() ?? 0,
    runtime: (map['runtime'] as num?)?.toInt() ?? 0,
    likes: (map['likes'] as num?)?.toInt() ?? 0,
    genres: List<String>.from(map['genres'] as List? ?? const []),
    poster: map['poster'] as String? ?? '',
    screenshots: List<String>.from(map['screenshots'] as List? ?? const []),
    tags: List<String>.from(map['tags'] as List? ?? const []),
  );
}