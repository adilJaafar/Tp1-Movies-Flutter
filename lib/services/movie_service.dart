import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie_model.dart';

class MovieService {
  static const String apiUrl = 'https://api.tvmaze.com/shows';

  Future<List<Movie>> fetchMovies() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        List data = json.decode(response.body);
        return data.map((json) => Movie.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load movies (status code: ${response.statusCode})');
      }
    } catch (e) {
      throw Exception('Failed to load movies: $e');
    }
  }
}
