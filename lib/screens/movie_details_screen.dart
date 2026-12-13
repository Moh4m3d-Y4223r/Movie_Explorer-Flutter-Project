
import 'package:material_ui/material_ui.dart';
import '../models/movie.dart';
import '../data/movie_data.dart';

class MovieDetailsScreen extends StatefulWidget {

  final Movie movie;

  MovieDetailsScreen(this.movie);

  @override
  State<MovieDetailsScreen> createState() {
    return MovieDetailsScreenState();
  }
}

class MovieDetailsScreenState extends State<MovieDetailsScreen> {

  @override
  Widget build(BuildContext context) {

    var movie = widget.movie;

    var isFavorite = favoriteMovies.contains(movie);

    return Scaffold(

      appBar: AppBar(
        title: Text("Movie Details"),
        backgroundColor: Color(0xFF18181F),

        actions: [

          // Favorite Button
          IconButton(
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : Colors.white,
            ),

            onPressed: () {

              setState(() {

                if (isFavorite) {
                  favoriteMovies.remove(movie);
                } else {
                  favoriteMovies.add(movie);
                }

              });

            },
          ),

        ],
      ),

      body: SingleChildScrollView(

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Container(
              height: 300,
              width: double.infinity,

              child: Image.asset(
                movie.poster,
                fit: BoxFit.contain,
              ),
            ),

            Padding(
              padding: EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Text(
                    movie.title,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 15),

                  Text(
                    "${movie.releaseYear}  •  ${movie.genre}",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                    ),
                  ),

                  SizedBox(height: 15),

                  Row(
                    children: [

                      Icon(
                        Icons.star,
                        color: Colors.amber,
                      ),

                      SizedBox(width: 5),

                      Text(
                        movie.rating.toString(),
                        style: TextStyle(fontSize: 18),
                      ),

                      SizedBox(width: 20),

                      Icon(Icons.access_time),

                      SizedBox(width: 5),

                      Text("${movie.duration} minutes"),

                    ],
                  ),

                  SizedBox(height: 25),

                  Text(
                    "Overview",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    movie.description,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),

                  SizedBox(height: 30),

                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },

                      child: Text("Go Back"),
                    ),
                  ),

                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}
