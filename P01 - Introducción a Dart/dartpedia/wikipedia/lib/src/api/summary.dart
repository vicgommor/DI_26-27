import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../model/summary.dart';

// Obtiene el resumen de un articulo aleatorio
Future<Summary> getRandomArticleSummary() async {
  final url = Uri.https('en.wikipedia.org', '/api/rest_v1/page/random/summary');

  final response = await http.get(url);

  if (response.statusCode == 200) {
    final jsonData = jsonDecode(response.body) as Map<String, Object?>;

    return Summary.fromJson(jsonData);
  }

  throw HttpException('Error HTTP: ${response.statusCode}', uri: url);
}

// Obtiene el resumen de un articulo concreto
Future<Summary> getArticleSummaryByTitle(String articleTitle) async {
  final url = Uri.https(
    'en.wikipedia.org',
    '/api/rest_v1/page/summary/$articleTitle',
  );

  final response = await http.get(url);

  if (response.statusCode == 200) {
    final jsonData = jsonDecode(response.body) as Map<String, Object?>;

    return Summary.fromJson(jsonData);
  }

  throw HttpException('Error HTTP: ${response.statusCode}', uri: url);
}
