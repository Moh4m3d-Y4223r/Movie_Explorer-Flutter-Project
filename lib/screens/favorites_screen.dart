
import 'package:material_ui/material_ui.dart';
import '../data/movie_data.dart';
import 'movie_details_screen.dart';

class FavoritesScreen extends StatefulWidget {
  @override
  State<FavoritesScreen> createState() {
    return FavoritesScreenState();
  }
}

class FavoritesScreenState extends State<FavoritesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Favorites"),
        backgroundColor: Color(0xFF18181F),
      ),

      body: favoriteMovies.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 70,
                    color: const Color.fromARGB(255, 98, 88, 88),
                  ),

                  SizedBox(height: 15),

                  Text(
                    "No Favorites Yet",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    "Add your favorite movies here.",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            )

          : ListView.builder(
              itemCount: favoriteMovies.length,

              itemBuilder: (context, index) {
                var movie = favoriteMovies[index];

                return ListTile(
                  leading: Image.asset(
                    movie.poster,
                    width: 55,
                    height: 75,
                    fit: BoxFit.cover,
                  ),

                  title: Text(movie.title),

                  subtitle: Text(
                    "${movie.releaseYear} • ${movie.rating}",
                  ),

                  trailing: IconButton(
                    icon: Icon(
                      Icons.favorite,
                      color: Colors.red,
                    ),

                    onPressed: () {
                      setState(() {
                        favoriteMovies.remove(movie);
                      });
                    },
                  ),

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return MovieDetailsScreen(movie);
                        },
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
