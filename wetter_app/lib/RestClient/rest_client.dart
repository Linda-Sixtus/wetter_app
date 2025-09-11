import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

//REST-CLIENT holt von API ab, decodiert JSON und cached die Ergebnisse..
//==========================================================================
abstract class RestClient {
  abstract String? baseUrl;
  dynamic get(String serviceUrl);
  static Map<String, String> responseCache = {};
  RestClient();
  Future<String> run(String serviceUrl) async {
    // Baue vollständige URL aus Basis-URL + Endpunkt-URL
    String fullUrl = baseUrl! + serviceUrl;
    // Check if response is already in cache
    if (responseCache[serviceUrl] is String) {
      return responseCache[serviceUrl] ?? "";
    }
    // http.get erwartet ein Uri-Objekt. Wir erstellen es aus der Anfrage-URL.
    Uri uri = Uri.parse(fullUrl);
    // Warte für 2 Sekunden, um die API-Schnittstelle nit dieser IP nicht zu überlasten.
    await Future.delayed(Duration(seconds: 2));
    // Hier passiert API-Aufruf
    final response = await http.get(uri);
    // TODO: Error handling

    // Fill result into response cache
    responseCache[serviceUrl] = response.body;
    return response.body;
  }
  //Decode JSON.. (Nach API request)
  dynamic getFromJson(String serviceUrl) async {
    String jsonString = await run(serviceUrl);
    return jsonDecode(jsonString); 
  }

}