class Movie {
  final int id;
  final String title;
  final String description;
  final String posterPath;

  Movie({
    required this.id,
    required this.title,
    required this.description,
    required this.posterPath,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    String summary = json['summary'] ?? 'No description available.';
    summary = summary.replaceAll(RegExp(r'<[^>]*>'), '');

    String poster = 'https://via.placeholder.com/150';
    if (json['image'] != null) {
      if (json['image']['medium'] != null) {
        poster = json['image']['medium'];
      } else if (json['image']['original'] != null) {
        poster = json['image']['original'];
      }
    }

    return Movie(
      id: json['id'] ?? 0,
      title: json['name'] ?? 'Unknown Title',
      description: summary,
      posterPath: poster,
    );
  }
}
