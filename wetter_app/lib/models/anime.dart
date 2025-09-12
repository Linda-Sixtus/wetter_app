import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class Anime extends StatelessWidget {
  String imagePath = "";
  String titleEnglish = "";
  String titleJapanese = "";
  int year = 0;
  String season = "N/A";
  String synopsis = "N/A";
  double score = 0;
  List<String> genres = [];
  String? trailer = "";

  Anime(
    {
      super.key,
      required this.imagePath, 
      required this.titleEnglish, 
      required this.titleJapanese,
      required this.year,
      required this.season,
      required this.synopsis,
      required this.score,
      required this.genres,
      required this.trailer,
      }
  );
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      height: 400,
        child: Animate(
          effects: [FadeEffect(duration: 500.ms),],
          child: Card(
             color: Colors.transparent, // Transparenter Hintergrund
          elevation: 1, // Schatteneffekt der Karte
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
           clipBehavior: Clip.hardEdge,
            child: Container(
              decoration: BoxDecoration(gradient: LinearGradient(
                colors: [
                  const Color.fromARGB(255, 255, 255, 255).withAlpha(20),
                  const Color.fromARGB(255, 144, 140, 245).withAlpha(80),
                  const Color.fromARGB(255, 140, 91, 234).withAlpha(60),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),),
              padding: EdgeInsets.only(left: 30, right: 30,),
              child: Column(
                children: [
                  Image.network(imagePath, height: 300,),
                  SizedBox(height: 8),
                  Text("Jahr: ${year > 0 ? year : "Not found"} ${(season != 'N/A') ? ", Season: $season" : ""}"),
                  SizedBox(height: 15),
                  Container(
                    padding: EdgeInsets.only(left: 10, right: 10,),
                    child: Column(
                      children: [
                        Text("Title (eng): $titleEnglish", 
                        style: TextStyle(
                          fontSize: 13, 
                          fontWeight: FontWeight.bold),),
                        Text("Title (jap): $titleJapanese", maxLines: 1, ),
                      ],
                    ),
                  ),
                ],
              ),
            )
          ),
        ),
    );
  }
}