import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../model/article.dart';

// Obtiene el contenido de un articulo
Future<List<Article>> getArticleByTitle(String title) async {
  final url = Uri.https('en.wikipedia.org', '/w/api.php', {
    'action': 'query',
    'format': 'json',
    'titles': title.trim(),
    'prop': 'extracts',
    'explaintext': '',
  });

  final response = await http.get(url);

  if (response.statusCode == 200) {
    final jsonData = jsonDecode(response.body) as Map<String, Object?>;

    return Article.listFromJson(jsonData);
  }

  throw HttpException('Error HTTP: ${response.statusCode}', uri: url);
}
