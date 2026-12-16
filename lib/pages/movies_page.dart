import 'package:flutter/material.dart';
import 'api_movie_home_page.dart';
import 'todo_page.dart';

class MoviesPage extends StatelessWidget {
  final int initialTabIndex;
  const MoviesPage({super.key, this.initialTabIndex = 0});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: initialTabIndex,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Movies & Todo Center'),
          backgroundColor: Colors.deepOrangeAccent,
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.list), text: 'Todo List'),
              Tab(icon: Icon(Icons.movie), text: 'Movies'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            TodoPage(),
            ApiMovieHomePage(),
          ],
        ),
      ),
    );
  }
}
