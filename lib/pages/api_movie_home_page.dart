import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/movie_model.dart';
import '../services/movie_service.dart';
import 'popular_movies_page.dart';

class ApiMovieHomePage extends StatefulWidget {
  const ApiMovieHomePage({super.key});

  @override
  State<ApiMovieHomePage> createState() => _ApiMovieHomePageState();
}

class _ApiMovieHomePageState extends State<ApiMovieHomePage> {
  final MovieService _movieService = MovieService();
  late Future<List<Movie>> _moviesFuture;
  String? selectedMovieTitle;

  @override
  void initState() {
    super.initState();
    _moviesFuture = _movieService.fetchMovies();
  }

  void _incrementCounter() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('no movies can be add now "Add/edit button pas valable a ce moment!!"')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Movie>>(
      future: _moviesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'Error: ${snapshot.error}',
                style: const TextStyle(color: Colors.red),
                textAlign: TextAlign.center,
              ),
            ),
          );
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('No movies available.'));
        }

        final movies = snapshot.data!;
        
        // Set initial selected movie title if not set
        if (selectedMovieTitle == null && movies.isNotEmpty) {
          selectedMovieTitle = movies.first.title;
        }

        final currentMovie = movies.firstWhere(
          (m) => m.title == selectedMovieTitle,
          orElse: () => movies.first,
        );

        return Scaffold(
          appBar: AppBar(
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
            title: const Text('Movie App'),
            actions: [
              IconButton(
                icon: const Icon(Icons.grid_view),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PopularMovies(),
                    ),
                  );
                },
              ),
            ],
          ),
          body: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 450),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    DropdownButton<String>(
                      iconSize: 20,
                      isExpanded: true,
                      value: currentMovie.title,
                      items: movies.map((movie) {
                        return DropdownMenuItem<String>(
                          value: movie.title,
                          child: Text(
                            movie.title,
                            overflow: TextOverflow.ellipsis,
                          ),
                        );
                      }).toList(),
                      onChanged: (newTitle) {
                        if (newTitle != null) {
                          setState(() {
                            selectedMovieTitle = newTitle;
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 20),
                    Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        children: [
                          Container(
                            height: 400,
                            width: double.infinity,
                            color: Colors.lightBlueAccent,
                            child: Image.network(
                              currentMovie.posterPath,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  const Center(
                                    child: Icon(Icons.broken_image, size: 50),
                                  ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  currentMovie.title,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Colors.cyan,
                                    fontSize: 25.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  currentMovie.description,
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.poppins(
                                    color: Colors.blueGrey,
                                    fontSize: 15.0,
                                    fontWeight: FontWeight.normal,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: _incrementCounter,
            tooltip: 'Add/Edit Movie',
            child: const Icon(Icons.movie_edit),
          ),
        );
      },
    );
  }
}
