import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:wetter_app/RestClient/anime_rest_client.dart';
import '../models/anime.dart';
import 'screens/detail_screen.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'dart:io' show Platform;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Anime App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color.fromARGB(255, 95, 0, 210),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: Colors.transparent,
      ),
      home: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 25, 1, 39),
              Color.fromARGB(255, 127, 34, 156),
              Color.fromARGB(255, 7, 2, 8),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: MyHomePage(title: "Suche"),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int year = 2024;
  String season = "summer";
  List<Anime> listViewWidgets = [];
  Future<List<Widget>>? result;
  TextEditingController yearController = TextEditingController();
  TextEditingController seasonController = TextEditingController();
  TextEditingController searchController = TextEditingController();
  Future<List<Anime>> updateListItems() async {
    List<Anime> result = [];
    AnimeRestClient animeRestClient = AnimeRestClient();
    result = await animeRestClient.getSeason(year, season: season);
    setState(() {
      listViewWidgets = result;
    });
    return result;
  }

  Future<List<Anime>> updateTopItems() async {
    List<Anime> result = [];
    AnimeRestClient animeRestClient = AnimeRestClient();
    result = await animeRestClient.getTopAnime();
    setState(() {
      listViewWidgets = result;
    });
    return result;
  }

  Future<List<Anime>> updateSearchedItems(String query) async {
    List<Anime> result = [];
    AnimeRestClient animeRestClient = AnimeRestClient();
    result = await animeRestClient.getByQuery(query);
    setState(() {
      listViewWidgets = result;
    });
    return result;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //=========================================================================================
      //=========================================================================================
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/anime3.png"),
            fit: BoxFit.cover,
          ),
        ),
        padding: EdgeInsets.all(40),
        width: 800,
        // height: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          //mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[
            SizedBox(height: 10),
            Image.asset('assets/logo_fluxmania.png'),
            //const Text('This is the Fluxi Anime App..'),
            Animate(
              effects: [
                FadeEffect(duration: 800.ms),
              ],
                
              child: FutureBuilder(
                future: result,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return SizedBox(
                      height: 276,
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }
                  if (snapshot.hasData ||
                      snapshot.connectionState == ConnectionState.done ||
                      snapshot.connectionState == ConnectionState.none) {
                    return SizedBox(
                      // height: 200,
                      child: Column(
                        children: [
                          TextField(
                            decoration: InputDecoration(labelText: "Suchbegriff"),
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                            controller: searchController,
                            onEditingComplete: () {
                              setState(() {
                                if (searchController.text.length > 3) {
                                  result = updateSearchedItems(
                                    searchController.text,
                                  );
                                }
                              });
                            },
                          ),
                          TextField(
                            decoration: InputDecoration(labelText: "Jahr"),
                            style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLength: 4,
                            controller: yearController,
                            keyboardType: TextInputType.number,
                            onEditingComplete: () {
                              if (yearController.text.length != 4) {
                                return;
                              }
                              setState(() {
                                year = int.
                                parse(yearController.text);
                                result = updateListItems();
                              });
                            },
                          ),
                          DropdownMenu(
                            label: Text("Season"),
                            width: 300,
                            menuHeight: 240,
                            controller: seasonController,
                            onSelected: (value) async {
                              setState(() {
                                season = value ?? "summer";
                              });
                              result = updateListItems();
                            },
                            dropdownMenuEntries: [
                              DropdownMenuEntry(
                                label: "Frühling",
                                value: "spring",
                              ),
                              DropdownMenuEntry(label: "Sommer", value: "summer"),
                              DropdownMenuEntry(label: "Herbst", value: "fall"),
                              DropdownMenuEntry(label: "Winter", value: "winter"),
                            ],
                          ),
                          SizedBox(height: 5),
                          ElevatedButton(
                            onPressed: () {
                              setState(() {
                                result = updateTopItems();
                              });
                            },
                            child: Text("TOP ANIME"),
                          ),
                        ],
                      ),
                    );
                  }
                  return Text("Error: ${snapshot.error}");
                },
              ),
            ),
            SizedBox(height: 10),
            Container(
              width: 500,
              height: 460,
              child: ListView.builder(
                clipBehavior: Clip.none,
                scrollDirection: Axis.horizontal,
                itemCount: listViewWidgets.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    child: listViewWidgets[index],
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              DetailScreen(anime: listViewWidgets[index]),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
