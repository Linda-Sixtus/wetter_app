import 'package:wetter_app/RestClient/rest_client.dart';
import '../models/anime.dart';

class AnimeRestClient extends RestClient {
  @override
  String? baseUrl = "https://api.jikan.moe/v4";
  @override
  dynamic get(String serviceUrl) {
    dynamic result = getFromJson(serviceUrl);
    return result;
    // Hier die felder auslesen und das resultat zurückgeben
  }
  Future<List<Anime>> getSeason(int year, {String season = "summer"}) async {
    String serviceUrl = "/seasons/$year/$season";
    dynamic resultFromJson = await getFromJson(serviceUrl);
    return buildAnimeList(resultFromJson);
  }
  Future<List<Anime>> getTopAnime() async {
    String serviceUrl = "/top/anime";
    dynamic resultFromJson = await getFromJson(serviceUrl);
    return buildAnimeList(resultFromJson);
    //Hier wurde Map aus JSON erstellt (in Result from JSON)
  }
  Future<List<Anime>> getByQuery(String query) async {
    String serviceUrl = "/anime?q=$query";
    dynamic resultFromJson = await getFromJson(serviceUrl);
    return buildAnimeList(resultFromJson);
  }

 /// Gibt eine Liste an Anime-Widgets zurück, welche aus der API-Rückgabe erzeugt werden.
  List<Anime> buildAnimeList(dynamic resultFromJson) {
    List<Anime> result = [];
    List<String> genres = [];
    
    if (resultFromJson["data"] is List) {
      for (Map<String, dynamic> dataItem in resultFromJson["data"]) {

        genres = [];
        // get genres
        if (dataItem["genres"] is List) {
          for (Map<String, dynamic> genreItem in dataItem["genres"]) {
            if (genreItem["name"] is String) {
             genres.add(genreItem["name"]);
            }
          }
        }

        result.add(
          Anime(
            imagePath: dataItem["images"]["jpg"]["large_image_url"], // ?? "..." -> Broken image, TODO
            titleEnglish: dataItem["title_english"] ?? "N/A",
            titleJapanese: dataItem["title_japanese"] ?? "N/A",
            year: dataItem["year"] ?? 0,
            season: dataItem["season"] ?? "N/A",
            synopsis: dataItem["synopsis"] ?? "N/A",
            score: dataItem["score"] ?? 0.0,
            genres: genres,
            trailer: dataItem["trailer"]["embed_url"] ?? "",
          ),
        );
      }
    }
    return result;
  }
}
