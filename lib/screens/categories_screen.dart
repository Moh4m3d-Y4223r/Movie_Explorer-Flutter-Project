
import 'package:material_ui/material_ui.dart';
import '../data/movie_data.dart';
import 'movie_details_screen.dart';

class CategoriesScreen extends StatelessWidget {

  final  categories = [
    "Action",
    "Sci-Fi",
    "Drama",
    "Romance",
    "Comedy",
    "Horror",
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Categories"),
        backgroundColor: Color(0xFF18181F),
      ),

      body: ListView.builder(

        itemCount: categories.length,

        itemBuilder: (context, index) {

          var category = categories[index];

          return ListTile(

            title: Text(
              category,
              style: TextStyle(fontSize: 18),
            ),

            trailing: Icon(Icons.arrow_forward_ios),

            onTap: () {

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return CategoryMoviesScreen(category);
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

class CategoryMoviesScreen extends StatelessWidget {

  final String category;

  CategoryMoviesScreen(this.category);

  @override
  Widget build(BuildContext context) {

    var filteredMovies = movies.where((movie) {
      return movie.genre == category;
    }).toList();

    return Scaffold(

      appBar: AppBar(
        title: Text(category),
        backgroundColor: Color(0xFF18181F),
      ),

      body: ListView.builder(

        itemCount: filteredMovies.length,

        itemBuilder: (context, index) {

          var movie = filteredMovies[index];

          return ListTile(

            leading: Icon(Icons.movie),

            title: Text(movie.title),

            subtitle: Text(
              "${movie.releaseYear} • ${movie.rating}",
            ),

            trailing: Icon(Icons.arrow_forward_ios),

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
