import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class Film {
  final String title;
  final String year;
  final String genre;
  final String synopsis;
  final String posterUrl;

  Film({
    required this.title,
    required this.year,
    required this.genre,
    required this.synopsis,
    required this.posterUrl,
  });
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Data film statis
  final List<Film> films = [
    Film(
      title: "annabelle",
      year: "2014",
      genre: "horor",
      synopsis:
          "Film ini menceritakan tentang sebuah boneka antik bernama Annabelle yang menjadi wadah bagi roh jahat.",
      posterUrl: "assets/images/anabelle.jpg",
    ),
    Film(
      title: "pengabdi setan",
      year: "2017",
      genre: "horor",
      synopsis:
          "Setelah ibunya meninggal, sebuah keluarga dihantui oleh roh jahat yang ternyata memiliki hubungan dengan masa lalu sang ibu..",
      posterUrl:
          "assets/images/pengabdi_setan.jpg",
    ),
    Film(
      title: "danur",
      year: "2016",
      genre: "horor, Drama",
      synopsis:
          "Risa, seorang gadis yang bisa melihat hantu, bersahabat dengan lima arwah anak Belanda.",
      posterUrl:
          "assets/images/danur.jpg",
    ),
    Film(
      title: "waktu magrib",
      year: "2023",
      genre: "horor, misteri",
      synopsis:
          "Dua anak kecil melanggar aturan tak tertulis untuk pulang sebelum waktu maghrib.",
      posterUrl:
          "assets/images/waktu_magrib.jpg",
    ),
    Film(
      title: "pabrik gula",
      year: "2024",
      genre: "horor",
      synopsis:
          "Sekelompok anak muda masuk ke sebuah pabrik gula tua yang sudah lama terbengkalai. Mereka tidak tahu bahwa tempat itu menyimpan kutukan dan arwah penasaran yang siap menuntut balas..",
      posterUrl:
          "assets/images/Pabrik_Gula.jpg",
    ),
  ];

  // List untuk menyimpan film favorit
  List<Film> favorites = [];

  void addToFavorites(Film film) {
    setState(() {
      if (!favorites.contains(film)) {
        favorites.add(film);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daftar Film',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        appBar: AppBar(
          title: Text("Daftar Film"),
          actions: [
            IconButton(
              icon: Icon(Icons.favorite),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FavoritesPage(favorites: favorites),
                  ),
                );
              },
            )
          ],
        ),
        body: ListView.builder(
          itemCount: films.length,
          itemBuilder: (context, index) {
            final film = films[index];
            return ListTile(
              leading: Image.network(film.posterUrl, width: 50, fit: BoxFit.cover),
              title: Text(film.title),
              subtitle: Text(film.year),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPage(
                      film: film,
                      onFavorite: () => addToFavorites(film),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final Film film;
  final VoidCallback onFavorite;

  DetailPage({required this.film, required this.onFavorite});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(film.title)),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(film.posterUrl),
            SizedBox(height: 16),
            Text(film.title, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text("Tahun: ${film.year}"),
            Text("Genre: ${film.genre}"),
            SizedBox(height: 10),
            Text(film.synopsis, textAlign: TextAlign.justify),
            SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                onFavorite();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("${film.title} ditambahkan ke Favorit")),
                );
              },
              icon: Icon(Icons.favorite_border),
              label: Text("Tambah ke Favorit"),
            )
          ],
        ),
      ),
    );
  }
}

class FavoritesPage extends StatelessWidget {
  final List<Film> favorites;

  FavoritesPage({required this.favorites});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Film Favorit")),
      body: favorites.isEmpty
          ? Center(child: Text("Belum ada film favorit"))
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final film = favorites[index];
                return ListTile(
                  leading: Image.network(film.posterUrl, width: 50, fit: BoxFit.cover),
                  title: Text(film.title),
                  subtitle: Text(film.year),
                );
              },
            ),
    );
  }
}
