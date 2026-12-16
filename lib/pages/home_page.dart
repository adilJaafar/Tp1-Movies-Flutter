import 'package:flutter/material.dart';
import '../models/user.dart';
import 'login_page.dart';
import 'movies_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _isAuthenticated = false;
  User? _currentUser;

  // LOGIN
  void onLogin(User user) {
    setState(() {
      _currentUser = user;
      _isAuthenticated = true;
    });
  }

  // LOGOUT
  void logout() {
    setState(() {
      _currentUser = null;
      _isAuthenticated = false;
    });
  }

  // OPEN LOGIN PAGE
  void openLogin() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LoginPage(
          onLogin: onLogin,
        ),
      ),
    );
  }

  void openMovies(int tabIndex) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MoviesPage(initialTabIndex: tabIndex),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrangeAccent,
        title: Text(
          _isAuthenticated
              ? 'Alucaser'
              : 'Page principale',
        ),
      ),

      // DRAWER
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // AFTER LOGIN
            if (_isAuthenticated) ...[
              UserAccountsDrawerHeader(
                decoration: const BoxDecoration(
                  color: Colors.blueGrey,
                ),
                accountName: Text(_currentUser!.name),
                accountEmail: Text(_currentUser!.email),
                currentAccountPicture: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Text(
                    _currentUser!.getInitials(),
                    style: const TextStyle(
                      fontSize: 30,
                      color: Colors.orangeAccent,
                    ),
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.list),
                title: const Text('Todo List'),
                onTap: () {
                  Navigator.pop(context);
                  openMovies(0);
                },
              ),
              ListTile(
                leading: const Icon(Icons.movie),
                title: const Text('Movies'),
                onTap: () {
                  Navigator.pop(context);
                  openMovies(1);
                },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Logout'),
                onTap: () {
                  Navigator.pop(context);
                  logout();
                },
              ),
            ]

            // BEFORE LOGIN
            else ...[
              const DrawerHeader(
                decoration: BoxDecoration(
                  color: Colors.deepOrangeAccent,
                ),
                child: Text(
                  'Menu',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.login),
                title: const Text('Login'),
                onTap: () {
                  Navigator.pop(context);
                  openLogin();
                },
              ),
            ],
          ],
        ),
      ),

      // BODY
      body: _isAuthenticated
          ? const MoviesPage()
          : Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.tour,
                    size: 100,
                    color: Colors.redAccent,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Bienvenue dans Movies App',
                    style: TextStyle(fontSize: 22),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: openLogin,
                    icon: const Icon(Icons.login),
                    label: const Text('Login'),
                  ),
                ],
              ),
            ),
    );
  }
}
