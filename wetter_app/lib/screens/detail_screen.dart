import '../models/anime.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.anime});
  final Anime anime;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Card(
          clipBehavior: Clip.none,
          child: SingleChildScrollView(
            child: Container(
              clipBehavior: Clip.none,
              // padding: EdgeInsets.only(left: 20, right: 20,),
              child: Column(
                children: [
                  Stack(
                    children: [
                      Image.network(anime.imagePath, height: 600),
                      Transform.translate(
                        offset: Offset(330, 60),
                        child: InkWell(
                          child:
                              Image.asset("assets/backButton2.png", width: 70)
                                  .animate()
                                  .fadeIn(duration: 500.ms)
                                  .scaleXY(end: 1.1),
                          onTap: () {
                            Navigator.pop(context);
                            Animate(
                              effects: [
                                FadeEffect(duration: 300.ms, delay: 200.ms),
                              ],
                            );
                          },
                        ),
                      ),
                      Transform.translate(
                        offset: Offset(290, 540),
                        child: Container(
                          
                          padding: EdgeInsets.only(left: 20, right: 15, top: 4, bottom: 4),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            color: Color.fromARGB(128, 25, 1, 39),
                          ),
                          child: Container(
                            width: 80,
                            child: Row(
                             
                              children: [
                                Icon(Icons.favorite, size: 20,),
                                Text(
                                  "  ${anime.score}",
                                  style: TextStyle(fontSize: 20),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  
                  // Genres
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 10,
                      children: [
                         for (String genre in anime.genres)
                        Container(
                          padding: EdgeInsets.only(left: 5, right: 5, top: 2, bottom: 2),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            color: Color.fromARGB(150, 104, 74, 159),
                          ),
                          child: Container(
                            width: 80,
                            child: 
                                Text(
                                  genre,
                                  style: TextStyle(fontSize: 15),
                                  textAlign: TextAlign.center,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10),
                  




                  Text(
                    "Jahr: ${anime.year > 0 ? anime.year : "Not found"} ${(anime.season != 'N/A') ? ", Season: ${anime.season}" : ""}",
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.all(23.0),
                    child: Column(
                      children: [
                        Text(
                          "Title (eng): ${anime.titleEnglish}",
                          style: TextStyle(
                            color: Color.fromARGB(255, 104, 74, 159),
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 5),
                        Text(
                          "Title (jap): ${anime.titleJapanese}",
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 20),
                        Divider(
                          height: 20,
                          thickness: 1,
                          indent: 40,
                          endIndent: 40,
                          color: const Color.fromARGB(255, 69, 40, 102),
                        ),
                        SizedBox(height: 20),
                        Text(
                          "Story: ${anime.synopsis}",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 20),
                        ).animate().fadeIn(duration: 800.ms),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
