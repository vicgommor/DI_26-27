import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../model/search_results.dart';

// Busca articulos relacionados con un termino
Future<SearchResults> search(String searchTerm) async {
  final url = Uri.https('en.wikipedia.org', '/w/api.php', {
    'action': 'opensearch',
    'format': 'json',
    'search': searchTerm,
  });

  final response = await http.get(url);

  if (response.statusCode == 200) {
    final jsonData = jsonDecode(response.body) as List<Object?>;

    return SearchResults.fromJson(jsonData);
  }

  throw HttpException('Error HTTP: ${response.statusCode}', uri: url);
}
